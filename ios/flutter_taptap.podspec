#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_taptap.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_taptap'
  s.version          = '0.1.0'
  s.summary          = 'TapTap SDK Flutter 插件，提供登录、排行榜等功能'
  s.description      = <<-DESC
TapTap SDK Flutter 插件，提供 TapTap 登录、获取用户信息、登出、排行榜等功能。
支持打开排行榜页面（总榜/好友榜）、提交分数、排行榜事件回调等功能。
                       DESC
  s.homepage         = 'https://github.com/yourusername/flutter_taptap'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Name' => 'your.email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.dependency 'TapTapCoreSDK'
  s.dependency 'TapTapLoginSDK'
  s.dependency 'TapTapLeaderboardSDK'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  # s.resource_bundles = {'flutter_taptap_privacy' => ['Resources/PrivacyInfo.xcprivacy']}
end