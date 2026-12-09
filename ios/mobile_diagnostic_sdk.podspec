Pod::Spec.new do |s|
  s.name             = 'mobile_diagnostic_sdk'
  s.version          = '1.0.0'
  s.summary          = 'Production-ready mobile diagnostic, capture detection, and incident upload SDK.'
  s.description      = <<-DESC
A reusable Flutter SDK for automatic screenshot and screen recording detection,
device diagnostics, network monitoring, API tracing, application event tracking,
local incident storage, and configurable automatic diagnostic uploads.
                       DESC
  s.homepage         = 'https://github.com/mobilediagnostic/mobile_diagnostic_sdk'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Mobile Diagnostic SDK Maintainers' => 'maintainers@mobilediagnostic.dev' }
  s.source           = { :path => '.' }
  s.source_files = 'mobile_diagnostic_sdk/Sources/mobile_diagnostic_sdk/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
  s.resource_bundles = {
    'mobile_diagnostic_sdk_privacy' => [
      'mobile_diagnostic_sdk/Sources/mobile_diagnostic_sdk/PrivacyInfo.xcprivacy'
    ]
  }
end
