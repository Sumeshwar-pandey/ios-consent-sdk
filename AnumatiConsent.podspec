Pod::Spec.new do |s|
  s.name             = 'AnumatiConsent'
  s.version          = '0.1.2'
  s.summary          = 'DPDPA consent SDK for iOS'
  s.homepage         = 'https://digitalanumati.com'
  s.license          = { :type => 'Proprietary', :text => 'Copyright (c) Digital Anumati. All rights reserved.' }
  s.author           = { 'Digital Anumati' => 'support@digitalanumati.com' }
  s.source           = { :http => 'https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.1.2/AnumatiConsent.xcframework.zip' }
  s.ios.deployment_target = '13.0'
  s.swift_version    = '5.9'
  s.vendored_frameworks = 'AnumatiConsent.xcframework'
end
