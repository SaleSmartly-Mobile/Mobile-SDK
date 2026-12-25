Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.6.0'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/ios/sdk/salesmartly-chat-ios-sdk-v1.6.0.zip',
    :sha256 => 'ae3ae9b1aec91dcafd78ae6c83beb4add13d8eafdb8fbd0ee80b33d7d94fd04a',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
