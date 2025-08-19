#
# Be sure to run `pod lib lint ManenoUI.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'ManenoUI'
  s.version          = '0.3.4'
  s.summary          = 'UI elements'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = "The most beautifull UI for the application. Buttons, fonts and colors"

  s.homepage         = 'https://Antalinka@bitbucket.org/maneno/maneno-v2-ui-kit.git'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Antalinka' => 'yantalinka@gmail.com' }
  s.source           = { :git => 'https://Antalinka@bitbucket.org/maneno/maneno-v2-ui-kit.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '13.0'
  s.swift_version = '5.0'
  s.source_files = ['ManenoUI/Classes/**/*.{swift,h,m}', 'Utils/**/*.{swift,h,m}']
  s.resource = ['Resources/**/*.{storyboard,xib}', 'ManenoUI/Classes/**/*.{storyboard,xib}']
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.resource_bundles = {
   'ManenoUI' => ['Resources/**/*.{xcassets,json,png,jpg,jpeg,plist,ttf}', 'ManenoUI/Classes/**/*.{xcassets,json,png,jpg,jpeg,plist}']
  }

  # s.public_header_files = 'Pod/Classes/**/*.h'
#  s.frameworks = 'ManenoAccessibility'
#  s.vendored_frameworks = 'ManenoAccessibility.framework'

  s.dependency 'ManenoAccessibility'
  s.dependency 'Texture'
end
