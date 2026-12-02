Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.1.2'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/260e3bde828373cdee3bc7113981f38a2b01bd20/ios/sdk/salesmartly-chat-ios-sdk-v1.1.2.zip',
    :sha256 => 'a7d8fd40cf44268d7a9888f16b7e2691c4f4bb522d7d2960375a03a92b46f8f1',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
