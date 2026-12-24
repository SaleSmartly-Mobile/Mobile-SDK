Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.5.0'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/066b7fbfa1ceb0d8b2e5583edebb6fc718359e3f/ios/sdk/salesmartly-chat-ios-sdk-v1.5.0.zip',
    :sha256 => 'c15b0ef352d1f3161cf7c6e3307163381a7ce22121daf37d98c7c722db4c53ab',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
