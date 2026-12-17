Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.3.0'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/288681c186a74553b31f9bc5870353eedea99ca2/ios/sdk/salesmartly-chat-ios-sdk-v1.3.0.zip',
    :sha256 => '7680d544a6aed01739930b3ed9f32b1a165d27f2c01ef35ec58bdcb20ca7595e',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
