Pod::Spec.new do |s|
  s.name                  = 'SalesmartlyChat'
  s.version               = '1.4.0'
  s.summary               = 'SaleSmartly Chat iOS SDK.'
  s.homepage              = 'https://github.com/SaleSmartly-Mobile/Mobile-SDK'
  s.license               = { :type => 'Proprietary' }
  s.author                = 'SaleSmartly'
  s.source                = {
    :http => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/26d865e25aa22ed4e4902e5c76906b1633610b57/ios/sdk/salesmartly-chat-ios-sdk-v1.4.0.zip',
    :sha256 => 'b53a57037eac19a0a1ac7972ad516cf2ccaee9a17cffb0cd3615740aaee5d18b',
  }
  s.vendored_frameworks   = 'SalesmartlyChat.xcframework'
  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
end
