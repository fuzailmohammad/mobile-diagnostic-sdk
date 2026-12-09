package dev.mobilediagnostic.mobile_diagnostic_sdk

import android.Manifest
import android.app.Activity
import android.app.ActivityManager
import android.app.Application
import android.content.ContentResolver
import android.content.Context
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.net.Uri
import android.os.BatteryManager
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.StatFs
import android.provider.MediaStore
import android.view.WindowManager
import androidx.annotation.RequiresApi
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executor
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import java.util.function.Consumer

/**
 * Native Android bridge for screenshot detection, screen recording state monitoring,
 * and privacy-safe device telemetry.
 */
class MobileDiagnosticSdkPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    EventChannel.StreamHandler,
    ActivityAware,
    Application.ActivityLifecycleCallbacks {

    companion object {
        private const val METHOD_CHANNEL = "dev.mobilediagnostic.mobile_diagnostic_sdk/methods"
        private const val EVENT_CHANNEL = "dev.mobilediagnostic.mobile_diagnostic_sdk/events"
    }

    private lateinit var applicationContext: Context
    private var methodChannel: MethodChannel? = null
    private var eventChannel: EventChannel? = null
    private var eventSink: EventChannel.EventSink? = null

    private val mainHandler = Handler(Looper.getMainLooper())
    private val mainExecutor: Executor = Executor { command ->
        if (Looper.myLooper() == Looper.getMainLooper()) {
            command.run()
        } else {
            mainHandler.post(command)
        }
    }

    private var currentActivity: Activity? = null
    private var registeredApplication: Application? = null
    private var isActivityActive: Boolean = false
    private var lifecycleRegistered: Boolean = false
    private var mediaQueryExecutor: ExecutorService? = null

    private var captureDetectionEnabled: Boolean = false
    private var screenshotDetectionEnabled: Boolean = false
    private var recordingDetectionEnabled: Boolean = false

    // API 34+ ScreenCaptureCallback
    private var screenCaptureCallback: Any? = null
    private var registeredCaptureActivity: Activity? = null

    // API 35+ WindowManager screen recording callback
    private var screenRecordingCallback: Any? = null
    private var registeredRecordingWindowManager: WindowManager? = null
    private var isRecordingActive: Boolean = false

    // Best-effort MediaStore ContentObserver for API < 34 when host app already holds read permission
    private var mediaStoreObserver: ContentObserver? = null
    private var lastObservedMediaUri: String? = null
    private var lastObservedMediaTimestampMs: Long = 0L

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        applicationContext = binding.applicationContext
        methodChannel = MethodChannel(binding.binaryMessenger, METHOD_CHANNEL).apply {
            setMethodCallHandler(this@MobileDiagnosticSdkPlugin)
        }
        eventChannel = EventChannel(binding.binaryMessenger, EVENT_CHANNEL).apply {
            setStreamHandler(this@MobileDiagnosticSdkPlugin)
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        stopCaptureDetection()
        unregisterLifecycleCallbacksIfNeeded()
        mediaQueryExecutor?.shutdownNow()
        mediaQueryExecutor = null
        methodChannel?.setMethodCallHandler(null)
        methodChannel = null
        eventChannel?.setStreamHandler(null)
        eventChannel = null
        eventSink = null
    }

    // region EventChannel.StreamHandler

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }

    // endregion

    // region ActivityAware

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        attachActivity(binding.activity)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        attachActivity(binding.activity)
    }

    override fun onDetachedFromActivityForConfigChanges() {
        detachActivity()
    }

    override fun onDetachedFromActivity() {
        detachActivity()
    }

    private fun attachActivity(activity: Activity) {
        currentActivity = activity
        registerLifecycleCallbacksIfNeeded(activity.application)
        isActivityActive = !activity.isFinishing && !activity.isDestroyed
        if (captureDetectionEnabled && isActivityActive) {
            registerNativeDetectors()
        }
    }

    private fun detachActivity() {
        unregisterNativeDetectors()
        unregisterLifecycleCallbacksIfNeeded()
        currentActivity = null
        isActivityActive = false
    }

    private fun registerLifecycleCallbacksIfNeeded(application: Application?) {
        if (!lifecycleRegistered && application != null) {
            application.registerActivityLifecycleCallbacks(this)
            registeredApplication = application
            lifecycleRegistered = true
        }
    }

    private fun unregisterLifecycleCallbacksIfNeeded() {
        val app = registeredApplication ?: currentActivity?.application ?: (applicationContext as? Application)
        if (lifecycleRegistered && app != null) {
            app.unregisterActivityLifecycleCallbacks(this)
        }
        registeredApplication = null
        lifecycleRegistered = false
    }

    // endregion

    // region Application.ActivityLifecycleCallbacks

    override fun onActivityCreated(activity: Activity, savedInstanceState: Bundle?) {}

    override fun onActivityStarted(activity: Activity) {
        if (activity === currentActivity) {
            isActivityActive = true
            if (captureDetectionEnabled) {
                registerNativeDetectors()
            }
        }
    }

    override fun onActivityResumed(activity: Activity) {
        if (activity === currentActivity) {
            isActivityActive = true
            if (captureDetectionEnabled) {
                registerNativeDetectors()
            }
        }
    }

    override fun onActivityPaused(activity: Activity) {}

    override fun onActivityStopped(activity: Activity) {
        if (activity === currentActivity) {
            isActivityActive = false
            unregisterScreenshotDetectors()
        }
    }

    override fun onActivitySaveInstanceState(activity: Activity, outState: Bundle) {}

    override fun onActivityDestroyed(activity: Activity) {
        if (activity === currentActivity) {
            isActivityActive = false
            unregisterNativeDetectors()
        }
    }

    // endregion

    // region MethodCallHandler

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "startCaptureDetection" -> {
                val enableScreenshots = call.argument<Boolean>("enableScreenshots") ?: true
                val enableRecording = call.argument<Boolean>("enableRecording") ?: true
                startCaptureDetection(enableScreenshots, enableRecording)
                result.success(
                    mapOf(
                        "started" to true,
                        "isRecording" to isRecordingActive,
                        "capabilities" to buildCapabilitiesMap(),
                    ),
                )
            }
            "stopCaptureDetection" -> {
                stopCaptureDetection()
                result.success(true)
            }
            "isScreenBeingRecorded" -> {
                result.success(isRecordingActive)
            }
            "getCapabilities" -> {
                result.success(buildCapabilitiesMap())
            }
            "getPlatformTelemetry" -> {
                result.success(collectPlatformTelemetry())
            }
            else -> result.notImplemented()
        }
    }

    // endregion

    private fun startCaptureDetection(enableScreenshots: Boolean, enableRecording: Boolean) {
        captureDetectionEnabled = true
        screenshotDetectionEnabled = enableScreenshots
        recordingDetectionEnabled = enableRecording
        registerNativeDetectors()
    }

    private fun stopCaptureDetection() {
        captureDetectionEnabled = false
        screenshotDetectionEnabled = false
        recordingDetectionEnabled = false
        unregisterNativeDetectors()
        isRecordingActive = false
    }

    private fun registerNativeDetectors() {
        if (screenshotDetectionEnabled && isActivityActive) {
            registerScreenshotDetector()
        } else {
            unregisterScreenshotDetectors()
        }
        if (recordingDetectionEnabled) {
            registerRecordingDetector()
        } else {
            unregisterRecordingDetector()
        }
    }

    private fun unregisterNativeDetectors() {
        unregisterScreenshotDetectors()
        unregisterRecordingDetector()
    }

    // region Screenshot Detection

    private fun registerScreenshotDetector() {
        val activity = currentActivity ?: return
        if (activity.isFinishing || activity.isDestroyed) return

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            if (!hasPermission(Manifest.permission.DETECT_SCREEN_CAPTURE)) {
                return
            }
            registerApi34ScreenshotCallback(activity)
        } else {
            registerLegacyMediaStoreObserverIfPermitted()
        }
    }

    private fun unregisterScreenshotDetectors() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            unregisterApi34ScreenshotCallback()
        }
        unregisterLegacyMediaStoreObserver()
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun registerApi34ScreenshotCallback(activity: Activity) {
        if (registeredCaptureActivity === activity && screenCaptureCallback != null) {
            return
        }
        unregisterApi34ScreenshotCallback()

        val callback = Activity.ScreenCaptureCallback {
            emitCaptureEvent(
                type = "SCREENSHOT_DETECTED",
                detectionMethod = "Activity.ScreenCaptureCallback",
                metadata = mapOf("apiLevel" to Build.VERSION.SDK_INT),
            )
        }
        try {
            activity.registerScreenCaptureCallback(mainExecutor, callback)
            screenCaptureCallback = callback
            registeredCaptureActivity = activity
        } catch (_: IllegalStateException) {
            // Activity was not in an active state to register yet; lifecycle callbacks will retry onStart/onResume.
        } catch (_: SecurityException) {
            // Host app removed DETECT_SCREEN_CAPTURE permission.
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun unregisterApi34ScreenshotCallback() {
        val activity = registeredCaptureActivity
        val callback = screenCaptureCallback as? Activity.ScreenCaptureCallback
        if (activity != null && callback != null) {
            try {
                activity.unregisterScreenCaptureCallback(callback)
            } catch (_: Exception) {
                // Ignore if already unregistered or activity destroyed.
            }
        }
        screenCaptureCallback = null
        registeredCaptureActivity = null
    }

    private fun registerLegacyMediaStoreObserverIfPermitted() {
        if (mediaStoreObserver != null) return
        val hasStoragePermission = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            hasPermission(Manifest.permission.READ_MEDIA_IMAGES)
        } else {
            hasPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
        }
        if (!hasStoragePermission) {
            return
        }

        val resolver: ContentResolver = applicationContext.contentResolver
        val executor = mediaQueryExecutor ?: Executors.newSingleThreadExecutor().also {
            mediaQueryExecutor = it
        }
        val observer = object : ContentObserver(mainHandler) {
            override fun onChange(selfChange: Boolean, uri: Uri?) {
                super.onChange(selfChange, uri)
                if (!captureDetectionEnabled || !screenshotDetectionEnabled || !isActivityActive) {
                    return
                }
                executor.execute {
                    inspectMediaStoreChange(resolver, uri)
                }
            }
        }
        try {
            resolver.registerContentObserver(
                MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                true,
                observer,
            )
            mediaStoreObserver = observer
        } catch (_: SecurityException) {
            // Ignore gracefully if OEM restricts observer registration.
        }
    }

    private fun unregisterLegacyMediaStoreObserver() {
        val observer = mediaStoreObserver ?: return
        try {
            applicationContext.contentResolver.unregisterContentObserver(observer)
        } catch (_: Exception) {
        }
        mediaStoreObserver = null
    }

    private fun inspectMediaStoreChange(resolver: ContentResolver, changedUri: Uri?) {
        val projection = mutableListOf(
            MediaStore.Images.Media._ID,
            MediaStore.Images.Media.DISPLAY_NAME,
            MediaStore.Images.Media.DATE_ADDED,
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            projection.add(MediaStore.Images.Media.RELATIVE_PATH)
        } else {
            @Suppress("DEPRECATION")
            projection.add(MediaStore.Images.Media.DATA)
        }

        val targetUri = changedUri ?: MediaStore.Images.Media.EXTERNAL_CONTENT_URI
        val sortOrder = "${MediaStore.Images.Media.DATE_ADDED} DESC"
        try {
            resolver.query(targetUri, projection.toTypedArray(), null, null, sortOrder)?.use { cursor ->
                if (!cursor.moveToFirst()) return
                val idIdx = cursor.getColumnIndex(MediaStore.Images.Media._ID)
                val nameIdx = cursor.getColumnIndex(MediaStore.Images.Media.DISPLAY_NAME)
                val dateIdx = cursor.getColumnIndex(MediaStore.Images.Media.DATE_ADDED)
                val pathIdx = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                    cursor.getColumnIndex(MediaStore.Images.Media.RELATIVE_PATH)
                } else {
                    @Suppress("DEPRECATION")
                    cursor.getColumnIndex(MediaStore.Images.Media.DATA)
                }

                val mediaId = if (idIdx >= 0) cursor.getLong(idIdx).toString() else targetUri.toString()
                val displayName = if (nameIdx >= 0) cursor.getString(nameIdx) ?: "" else ""
                val relativePath = if (pathIdx >= 0) cursor.getString(pathIdx) ?: "" else ""
                val dateAddedSec = if (dateIdx >= 0) cursor.getLong(dateIdx) else 0L

                val nowSec = System.currentTimeMillis() / 1000L
                val isRecent = dateAddedSec == 0L || kotlin.math.abs(nowSec - dateAddedSec) <= 10L
                val looksLikeScreenshot =
                    displayName.contains("screenshot", ignoreCase = true) ||
                        relativePath.contains("screenshot", ignoreCase = true)

                val nowMs = System.currentTimeMillis()
                val isDuplicate = mediaId == lastObservedMediaUri &&
                    (nowMs - lastObservedMediaTimestampMs) < 2500L

                if (isRecent && looksLikeScreenshot && !isDuplicate) {
                    lastObservedMediaUri = mediaId
                    lastObservedMediaTimestampMs = nowMs
                    emitCaptureEvent(
                        type = "SCREENSHOT_DETECTED",
                        detectionMethod = "MediaStoreContentObserver_BestEffort",
                        metadata = mapOf(
                            "apiLevel" to Build.VERSION.SDK_INT,
                            "bestEffort" to true,
                        ),
                    )
                }
            }
        } catch (_: Exception) {
            // OEM MediaStore providers may throw SecurityException or IllegalArgumentException on custom URIs.
        }
    }

    // endregion

    // region Screen Recording Detection (Android 15 / API 35+)

    private fun registerRecordingDetector() {
        if (Build.VERSION.SDK_INT < 35) {
            return
        }
        if (!hasPermission(Manifest.permission.DETECT_SCREEN_RECORDING)) {
            return
        }
        val activity = currentActivity ?: return
        val windowManager = activity.windowManager ?: return
        if (registeredRecordingWindowManager === windowManager && screenRecordingCallback != null) {
            return
        }
        unregisterRecordingDetector()
        registerApi35RecordingCallback(windowManager)
    }

    @RequiresApi(35)
    private fun registerApi35RecordingCallback(windowManager: WindowManager) {
        val callback = Consumer<Int> { state ->
            val nowRecording = state == WindowManager.SCREEN_RECORDING_STATE_VISIBLE
            handleRecordingStateChange(nowRecording, "WindowManager.addScreenRecordingCallback")
        }
        try {
            val initialState = windowManager.addScreenRecordingCallback(mainExecutor, callback)
            screenRecordingCallback = callback
            registeredRecordingWindowManager = windowManager
            val initiallyRecording = initialState == WindowManager.SCREEN_RECORDING_STATE_VISIBLE
            handleRecordingStateChange(initiallyRecording, "WindowManager.addScreenRecordingCallback")
        } catch (_: SecurityException) {
            // Host app stripped DETECT_SCREEN_RECORDING permission.
        } catch (_: Exception) {
            // Defensive fallback on vendor customizations.
        }
    }

    private fun unregisterRecordingDetector() {
        if (Build.VERSION.SDK_INT >= 35) {
            val wm = registeredRecordingWindowManager
            @Suppress("UNCHECKED_CAST")
            val callback = screenRecordingCallback as? Consumer<Int>
            if (wm != null && callback != null) {
                try {
                    wm.removeScreenRecordingCallback(callback)
                } catch (_: Exception) {
                }
            }
        }
        screenRecordingCallback = null
        registeredRecordingWindowManager = null
    }

    private fun handleRecordingStateChange(nowRecording: Boolean, detectionMethod: String) {
        if (nowRecording == isRecordingActive) {
            return
        }
        isRecordingActive = nowRecording
        emitCaptureEvent(
            type = if (nowRecording) "SCREEN_RECORDING_STARTED" else "SCREEN_RECORDING_STOPPED",
            detectionMethod = detectionMethod,
            metadata = mapOf("apiLevel" to Build.VERSION.SDK_INT),
        )
    }

    // endregion

    // region Telemetry & Capabilities

    private fun collectPlatformTelemetry(): Map<String, Any?> {
        val batteryManager = applicationContext.getSystemService(Context.BATTERY_SERVICE) as? BatteryManager
        val rawBattery = batteryManager?.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
        val batteryLevel = if (rawBattery != null && rawBattery in 0..100) rawBattery else null

        var availableStorageBytes: Long? = null
        try {
            val stat = StatFs(Environment.getDataDirectory().path)
            availableStorageBytes = stat.availableBytes
        } catch (_: Exception) {
        }

        var availableMemoryBytes: Long? = null
        var totalMemoryBytes: Long? = null
        try {
            val activityManager = applicationContext.getSystemService(Context.ACTIVITY_SERVICE) as? ActivityManager
            if (activityManager != null) {
                val memInfo = ActivityManager.MemoryInfo()
                activityManager.getMemoryInfo(memInfo)
                availableMemoryBytes = memInfo.availMem
                totalMemoryBytes = memInfo.totalMem
            }
        } catch (_: Exception) {
        }

        val architecture = Build.SUPPORTED_ABIS.firstOrNull()

        return mapOf(
            "platform" to "android",
            "osName" to "Android",
            "osVersion" to Build.VERSION.RELEASE,
            "sdkVersion" to Build.VERSION.SDK_INT,
            "architecture" to architecture,
            "batteryLevel" to batteryLevel,
            "availableStorageBytes" to availableStorageBytes,
            "availableMemoryBytes" to availableMemoryBytes,
            "totalMemoryBytes" to totalMemoryBytes,
            "isRecording" to isRecordingActive,
            "capabilities" to buildCapabilitiesMap(),
        )
    }

    private fun buildCapabilitiesMap(): Map<String, Any?> {
        val apiLevel = Build.VERSION.SDK_INT
        val hasApi34Screenshot = apiLevel >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE &&
            hasPermission(Manifest.permission.DETECT_SCREEN_CAPTURE)
        val hasLegacyMediaPermission = if (apiLevel >= Build.VERSION_CODES.TIRAMISU) {
            hasPermission(Manifest.permission.READ_MEDIA_IMAGES)
        } else {
            hasPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
        }
        val hasApi35Recording = apiLevel >= 35 &&
            hasPermission(Manifest.permission.DETECT_SCREEN_RECORDING)

        val screenshotSupport = when {
            hasApi34Screenshot -> "official_api34"
            apiLevel < Build.VERSION_CODES.UPSIDE_DOWN_CAKE && hasLegacyMediaPermission -> "best_effort_mediastore"
            else -> "unavailable_below_api34_without_media_permission"
        }
        val recordingSupport = if (hasApi35Recording) {
            "official_api35"
        } else {
            "unavailable_below_api35"
        }

        return mapOf(
            "platform" to "android",
            "apiLevel" to apiLevel,
            "screenshotDetectionSupport" to screenshotSupport,
            "screenRecordingDetectionSupport" to recordingSupport,
            "supportsOfficialScreenshotDetection" to hasApi34Screenshot,
            "supportsOfficialScreenRecordingDetection" to hasApi35Recording,
        )
    }

    private fun hasPermission(permission: String): Boolean {
        return applicationContext.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED
    }

    private fun emitCaptureEvent(
        type: String,
        detectionMethod: String,
        metadata: Map<String, Any?> = emptyMap(),
    ) {
        val payload = mapOf(
            "type" to type,
            "timestampMillis" to System.currentTimeMillis(),
            "platform" to "android",
            "osVersion" to "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})",
            "detectionMethod" to detectionMethod,
            "metadata" to metadata,
        )
        mainHandler.post {
            eventSink?.success(payload)
        }
    }

    // endregion
}
