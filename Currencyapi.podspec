Pod::Spec.new do |s|
  s.name             = 'Currencyapi'
  s.version          = '0.1.0'
  s.summary          = 'Swift client for currencyapi.com API.'
  s.description      = 'Latest and historical FX via currencyapi. See https://currencyapi.com/docs'
  s.homepage         = 'https://currencyapi.com'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'EverAPI' => 'support@currencyapi.com' }
  s.source           = { :git => 'https://github.com/martechdev/currencyapi-ios.git', :tag => s.version.to_s }
  s.swift_version    = '5.9'
  s.ios.deployment_target = '12.0'
  s.macos.deployment_target = '10.15'
  s.source_files     = 'Sources/**/*.{swift}'
  s.frameworks       = 'Foundation'
end
