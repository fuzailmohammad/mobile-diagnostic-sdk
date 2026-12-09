import Flutter
import Foundation
import UIKit
import os

public final class MobileDiagnosticSdkPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
  private static let methodChannelName = "dev.mobilediagnostic.mobile_diagnostic_sdk/methods"
  private static let eventChannelName = "dev.mobilediagnostic.mobile_diagnostic_sdk/events"

  private var methodChannel: FlutterMethodChannel?
  private var eventChannel: FlutterEventChannel?
  private var eventSink: FlutterEventSink?

  private var captureDetectionEnabled = false
  private var screenshotDetectionEnabled = false
  private var recordingDetectionEnabled = false
  private var isRecordingActive = false
  private var detectionGeneration: UInt = 0

  private var notificationObservers: [NSObjectProtocol] = []
  private var sceneTraitRegistrations: [ObjectIdentifier: Any] = [:]

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = MobileDiagnosticSdkPlugin()
    let methodChannel = FlutterMethodChannel(
      name: methodChannelName,
      binaryMessenger: registrar.messenger()
    )
    let eventChannel = FlutterEventChannel(
      name: eventChannelName,
      binaryMessenger: registrar.messenger()
    )
    instance.methodChannel = methodChannel
    instance.eventChannel = eventChannel

    registrar.addMethodCallDelegate(instance, channel: methodChannel)
    eventChannel.setStreamHandler(instance)
  }

  deinit {
    let center = NotificationCenter.default
    for observer in notificationObservers {
      center.removeObserver(observer)
    }
    notificationObservers.removeAll()
    sceneTraitRegistrations.removeAll()
  }

  public func detachFromEngine(for registrar: FlutterPluginRegistrar) {
    stopCaptureDetection()
    methodChannel?.setMethodCallHandler(nil)
    eventChannel?.setStreamHandler(nil)
    eventSink = nil
  }

  // MARK: - FlutterStreamHandler

  public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    self.eventSink = events
    return nil
  }

  public func onCancel(withArguments arguments: Any?) -> FlutterError? {
    self.eventSink = nil
    return nil
  }

  // MARK: - FlutterMethodCallHandler

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "startCaptureDetection":
      let args = call.arguments as? [String: Any]
      let enableScreenshots = (args?["enableScreenshots"] as? Bool) ?? true
      let enableRecording = (args?["enableRecording"] as? Bool) ?? true
      startCaptureDetection(
        enableScreenshots: enableScreenshots,
        enableRecording: enableRecording,
        completion: result
      )

    case "stopCaptureDetection":
      stopCaptureDetection()
      result(true)

    case "isScreenBeingRecorded":
      DispatchQueue.main.async { [weak self] in
        MainActor.assumeIsolated {
          guard let self = self else {
            result(false)
            return
          }
          result(self.evaluateCurrentCaptureState())
        }
      }

    case "getCapabilities":
      if Thread.isMainThread {
        MainActor.assumeIsolated {
          result(buildCapabilitiesMap())
        }
      } else {
        DispatchQueue.main.async { [weak self] in
          MainActor.assumeIsolated {
            guard let self = self else {
              result([:])
              return
            }
            result(self.buildCapabilitiesMap())
          }
        }
      }

    case "getPlatformTelemetry":
      DispatchQueue.main.async { [weak self] in
        MainActor.assumeIsolated {
          guard let self = self else {
            result([:])
            return
          }
          result(self.collectPlatformTelemetry())
        }
      }

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  // MARK: - Capture Detection Control

  private func startCaptureDetection(
    enableScreenshots: Bool,
    enableRecording: Bool,
    completion: @escaping FlutterResult
  ) {
    detectionGeneration &+= 1
    let requestGeneration = detectionGeneration
    let work: @MainActor () -> Void = { [weak self] in
      guard let self = self, self.detectionGeneration == requestGeneration else {
        completion(["started": false])
        return
      }
      self.unregisterAllObservers()
      self.captureDetectionEnabled = true
      self.screenshotDetectionEnabled = enableScreenshots
      self.recordingDetectionEnabled = enableRecording

      if enableScreenshots {
        self.registerScreenshotObserver()
      }
      if enableRecording {
        self.registerRecordingObservers()
        let initialCaptured = self.evaluateCurrentCaptureState()
        self.handleRecordingStateChange(
          nowRecording: initialCaptured,
          detectionMethod: self.recordingDetectionMethodName()
        )
      }

      completion([
        "started": true,
        "isRecording": self.isRecordingActive,
        "capabilities": self.buildCapabilitiesMap(),
      ])
    }

    if Thread.isMainThread {
      MainActor.assumeIsolated(work)
    } else {
      DispatchQueue.main.async {
        MainActor.assumeIsolated(work)
      }
    }
  }

  private func stopCaptureDetection() {
    detectionGeneration &+= 1
    captureDetectionEnabled = false
    screenshotDetectionEnabled = false
    recordingDetectionEnabled = false
    isRecordingActive = false
    if Thread.isMainThread {
      MainActor.assumeIsolated {
        unregisterAllObservers()
      }
    } else {
      DispatchQueue.main.async { [weak self] in
        MainActor.assumeIsolated {
          self?.unregisterAllObservers()
        }
      }
    }
  }

  // MARK: - Observers

  @MainActor
  private func registerScreenshotObserver() {
    let center = NotificationCenter.default
    let observer = center.addObserver(
      forName: UIApplication.userDidTakeScreenshotNotification,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      MainActor.assumeIsolated {
        guard let self = self,
              self.captureDetectionEnabled,
              self.screenshotDetectionEnabled else {
          return
        }
        self.emitCaptureEvent(
          type: "SCREENSHOT_DETECTED",
          detectionMethod: "UIApplication.userDidTakeScreenshotNotification",
          metadata: [
            "postCaptureNotification": true,
            "systemVersion": UIDevice.current.systemVersion,
          ]
        )
      }
    }
    notificationObservers.append(observer)
  }

  @MainActor
  private func registerRecordingObservers() {
    let center = NotificationCenter.default

    let screenObserver = center.addObserver(
      forName: UIScreen.capturedDidChangeNotification,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      MainActor.assumeIsolated {
        self?.evaluateAndEmitRecordingChange(source: "UIScreen.capturedDidChangeNotification")
      }
    }
    notificationObservers.append(screenObserver)

    let activeObserver = center.addObserver(
      forName: UIApplication.didBecomeActiveNotification,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      MainActor.assumeIsolated {
        self?.registerSceneTraitObserversIfAvailable()
        self?.evaluateAndEmitRecordingChange(source: "UIApplication.didBecomeActiveNotification")
      }
    }
    notificationObservers.append(activeObserver)

    let sceneActivateObserver = center.addObserver(
      forName: UIScene.didActivateNotification,
      object: nil,
      queue: .main
    ) { [weak self] notification in
      MainActor.assumeIsolated {
        if let windowScene = notification.object as? UIWindowScene {
          self?.registerTraitObserver(for: windowScene)
        }
        self?.evaluateAndEmitRecordingChange(source: "UIScene.didActivateNotification")
      }
    }
    notificationObservers.append(sceneActivateObserver)

    let sceneDisconnectObserver = center.addObserver(
      forName: UIScene.didDisconnectNotification,
      object: nil,
      queue: .main
    ) { [weak self] notification in
      MainActor.assumeIsolated {
        if let windowScene = notification.object as? UIWindowScene {
          self?.unregisterTraitObserver(for: windowScene)
        }
        self?.evaluateAndEmitRecordingChange(source: "UIScene.didDisconnectNotification")
      }
    }
    notificationObservers.append(sceneDisconnectObserver)

    registerSceneTraitObserversIfAvailable()
  }

  @MainActor
  private func registerSceneTraitObserversIfAvailable() {
    guard #available(iOS 17.0, *) else { return }
    for scene in UIApplication.shared.connectedScenes {
      if let windowScene = scene as? UIWindowScene {
        registerTraitObserver(for: windowScene)
      }
    }
  }

  @MainActor
  private func registerTraitObserver(for windowScene: UIWindowScene) {
    guard #available(iOS 17.0, *) else { return }
    let key = ObjectIdentifier(windowScene)
    if sceneTraitRegistrations[key] != nil {
      return
    }
    let registration = windowScene.registerForTraitChanges([UITraitSceneCaptureState.self]) { [weak self] (_: UIWindowScene, _) in
      MainActor.assumeIsolated {
        self?.evaluateAndEmitRecordingChange(source: "UIWindowScene.traitCollection.sceneCaptureState")
      }
    }
    sceneTraitRegistrations[key] = registration
  }

  @MainActor
  private func unregisterTraitObserver(for windowScene: UIWindowScene) {
    guard #available(iOS 17.0, *) else { return }
    let key = ObjectIdentifier(windowScene)
    if let registration = sceneTraitRegistrations.removeValue(forKey: key) as? UITraitChangeRegistration {
      windowScene.unregisterForTraitChanges(registration)
    }
  }

  @MainActor
  private func unregisterAllObservers() {
    let center = NotificationCenter.default
    for observer in notificationObservers {
      center.removeObserver(observer)
    }
    notificationObservers.removeAll()

    if #available(iOS 17.0, *) {
      for scene in UIApplication.shared.connectedScenes {
        if let windowScene = scene as? UIWindowScene {
          unregisterTraitObserver(for: windowScene)
        }
      }
    }
    sceneTraitRegistrations.removeAll()
  }

  @MainActor
  @discardableResult
  private func evaluateCurrentCaptureState() -> Bool {
    if #available(iOS 17.0, *) {
      let windowScenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
      if windowScenes.contains(where: { $0.traitCollection.sceneCaptureState == .active }) {
        return true
      }
    }
    return UIScreen.screens.contains(where: { $0.isCaptured })
  }

  @MainActor
  private func evaluateAndEmitRecordingChange(source: String) {
    guard captureDetectionEnabled, recordingDetectionEnabled else { return }
    let nowRecording = evaluateCurrentCaptureState()
    handleRecordingStateChange(nowRecording: nowRecording, detectionMethod: source)
  }

  @MainActor
  private func handleRecordingStateChange(nowRecording: Bool, detectionMethod: String) {
    if nowRecording == isRecordingActive {
      return
    }
    isRecordingActive = nowRecording
    emitCaptureEvent(
      type: nowRecording ? "SCREEN_RECORDING_STARTED" : "SCREEN_RECORDING_STOPPED",
      detectionMethod: detectionMethod,
      metadata: [
        "systemVersion": UIDevice.current.systemVersion,
        "notes": "iOS capture APIs report screen recording, AirPlay, and mirroring collectively.",
      ]
    )
  }

  private func recordingDetectionMethodName() -> String {
    if #available(iOS 17.0, *) {
      return "UIWindowScene.sceneCaptureState+UIScreen.isCaptured"
    }
    return "UIScreen.capturedDidChangeNotification"
  }

  // MARK: - Telemetry & Capabilities

  @MainActor
  private func collectPlatformTelemetry() -> [String: Any?] {
    let device = UIDevice.current
    let previousMonitoring = device.isBatteryMonitoringEnabled
    if !previousMonitoring {
      device.isBatteryMonitoringEnabled = true
    }
    let rawBattery = device.batteryLevel
    if !previousMonitoring {
      device.isBatteryMonitoringEnabled = false
    }
    let batteryLevel: Int? = rawBattery >= 0.0 ? Int((rawBattery * 100.0).rounded()) : nil

    var availableStorageBytes: Int64? = nil
    do {
      let homeUrl = URL(fileURLWithPath: NSHomeDirectory())
      let values = try homeUrl.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey])
      if let capacity = values.volumeAvailableCapacityForImportantUsage {
        availableStorageBytes = capacity
      }
    } catch {
      // Fall back below if needed
    }
    if availableStorageBytes == nil {
      if let attrs = try? FileManager.default.attributesOfFileSystem(forPath: NSHomeDirectory()),
         let freeSize = attrs[.systemFreeSize] as? NSNumber {
        availableStorageBytes = freeSize.int64Value
      }
    }

    let totalMemoryBytes = Int64(ProcessInfo.processInfo.physicalMemory)
    let availableMemoryBytes = Int64(os_proc_available_memory())
    let arch = currentArchitecture()

    return [
      "platform": "ios",
      "osName": device.systemName,
      "osVersion": device.systemVersion,
      "sdkVersion": nil,
      "architecture": arch,
      "batteryLevel": batteryLevel,
      "availableStorageBytes": availableStorageBytes,
      "availableMemoryBytes": availableMemoryBytes > 0 ? availableMemoryBytes : nil,
      "totalMemoryBytes": totalMemoryBytes > 0 ? totalMemoryBytes : nil,
      "isRecording": evaluateCurrentCaptureState(),
      "capabilities": buildCapabilitiesMap(),
    ]
  }

  @MainActor
  private func buildCapabilitiesMap() -> [String: Any?] {
    let usesSceneCaptureState: Bool
    if #available(iOS 17.0, *) {
      usesSceneCaptureState = true
    } else {
      usesSceneCaptureState = false
    }
    return [
      "platform": "ios",
      "systemVersion": UIDevice.current.systemVersion,
      "screenshotDetectionSupport": "official_post_capture_notification",
      "screenRecordingDetectionSupport": usesSceneCaptureState
        ? "official_scene_capture_state_and_uiscreen"
        : "official_uiscreen_is_captured",
      "supportsOfficialScreenshotDetection": true,
      "supportsOfficialScreenRecordingDetection": true,
      "preventsScreenshots": false,
      "distinguishesAirPlayFromRecording": false,
    ]
  }

  private func currentArchitecture() -> String {
    #if arch(arm64)
      return "arm64"
    #elseif arch(x86_64)
      return "x86_64"
    #else
      return "unknown"
    #endif
  }

  @MainActor
  private func emitCaptureEvent(
    type: String,
    detectionMethod: String,
    metadata: [String: Any] = [:]
  ) {
    let payload: [String: Any] = [
      "type": type,
      "timestampMillis": Int64(Date().timeIntervalSince1970 * 1000.0),
      "platform": "ios",
      "osVersion": "iOS \(UIDevice.current.systemVersion)",
      "detectionMethod": detectionMethod,
      "metadata": metadata,
    ]
    eventSink?(payload)
  }
}
