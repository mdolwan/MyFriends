# Uncomment the next line to define a global platform for your project
 platform :ios, '10.0'

target 'MesAmies' do
  # Comment the next line if you don't want to use dynamic frameworks
   use_frameworks!

  # Pods for MesAmies
  pod 'Alamofire', '~> 5.2'
  pod 'IQKeyboardManagerSwift'
  pod 'SDWebImage', '~> 5.0'
  pod 'Socket.IO-Client-Swift', '~> 16.0.1'
  target 'MesAmiesTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'MesAmiesUITests' do
    # Pods for testing
  end

end
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
    # some older pods don't support some architectures, anything over iOS 11 resolves that
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
    end
  end
end