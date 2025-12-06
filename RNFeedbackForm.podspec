require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "RNFeedbackForm"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.description  = "A beautiful and customizable feedback form component built with React Native that can be easily integrated into iOS native applications using CocoaPods or Swift Package Manager."
  s.homepage     = "https://github.com/YOUR_USERNAME/react-native-feedback-form"
  s.license      = package["license"]
  s.authors      = { "Your Name" => "your.email@example.com" }
  s.platforms    = { :ios => "12.0" }
  s.source       = { :git => "https://github.com/YOUR_USERNAME/react-native-feedback-form.git", :tag => "v#{s.version}" }

  s.source_files = "ios/**/*.{h,m,mm,swift}"
  s.requires_arc = true

  s.dependency "React-Core"
  
  # Swift support
  s.swift_version = "5.0"
end
