Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.2.2'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/4682b4932706dcac0ece661a1ecc8cfe66a9e25d/ios/sdk/salesmartly-chat-ios-sdk-v1.2.2.zip',
    :sha256 => 'f94b7c83d4b952187c719f1e6877fc33a733d0da51087ce14b96e8b43231ea2f',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
