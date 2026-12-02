Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.2.1'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/66c424e3cad7699470b4d8ca8092546f20b2404e/ios/sdk/salesmartly-chat-ios-sdk-v1.2.1.zip',
    :sha256 => '0dd5ab38641ef82fe1d04107ffd71c53498e6e191b4951d42407d8b23781d2ae',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
