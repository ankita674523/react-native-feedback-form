# React Native Feedback Form

A customizable feedback form component built with React Native that can be easily integrated into iOS native applications using **CocoaPods** or **Swift Package Manager (SPM)**.

## Features

- ✅ Beautiful, customizable UI
- ✅ Star rating system (1-5 stars)
- ✅ Form validation
- ✅ Email validation
- ✅ Easy integration via CocoaPods or SPM
- ✅ Native iOS presentation
- ✅ Event callbacks for feedback submission
- ✅ Customizable colors

## Requirements

- iOS 12.0+
- React Native 0.60+
- Swift 5.0+

## Installation

### Option 1: CocoaPods

1. Add the following to your `Podfile`:

```ruby
pod 'RNFeedbackForm', :path => '../path/to/react-native-feedback-form'
```

2. Install the pod:

```bash
cd ios
pod install
cd ..
```

### Option 2: Swift Package Manager

1. In Xcode, go to **File > Add Packages...**
2. Enter the repository URL or select a local package
3. Add the package to your project

Alternatively, add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/yourusername/react-native-feedback-form.git", from: "1.0.0")
]
```

## Setup

### 1. Install React Native in Your iOS Project

If you haven't already integrated React Native into your iOS app, follow these steps:

```bash
# In your project root
npm init -y
npm install react react-native
```

### 2. Configure Your iOS Project

Add the following to your `ios/Podfile`:

```ruby
require_relative '../node_modules/react-native/scripts/react_native_pods'
require_relative '../node_modules/@react-native-community/cli-platform-ios/native_modules'

platform :ios, '12.0'

target 'YourApp' do
  use_react_native!(
    :path => '../node_modules/react-native',
    :hermes_enabled => false
  )
  
  pod 'RNFeedbackForm', :path => '../node_modules/react-native-feedback-form'
end
```

### 3. Create React Native Bundle

Create an `index.js` file in your project root:

```javascript
import { AppRegistry } from 'react-native';
import { FeedbackForm } from 'react-native-feedback-form';

AppRegistry.registerComponent('FeedbackForm', () => FeedbackForm);
```

### 4. Add React Native Bridge to AppDelegate

**For Objective-C (AppDelegate.m):**

```objective-c
#import <React/RCTBundleURLProvider.h>
#import <React/RCTRootView.h>

@implementation AppDelegate {
  RCTBridge *_bridge;
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
  _bridge = [[RCTBridge alloc] initWithDelegate:self launchOptions:launchOptions];
  return YES;
}

- (NSURL *)sourceURLForBridge:(RCTBridge *)bridge {
#if DEBUG
  return [[RCTBundleURLProvider sharedSettings] jsBundleURLForBundleRoot:@"index"];
#else
  return [[NSBundle mainBundle] URLForResource:@"main" withExtension:@"jsbundle"];
#endif
}

@end
```

**For Swift (AppDelegate.swift):**

```swift
import UIKit
import React

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate, RCTBridgeDelegate {
    
    var window: UIWindow?
    var bridge: RCTBridge!
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        bridge = RCTBridge(delegate: self, launchOptions: launchOptions)
        return true
    }
    
    func sourceURL(for bridge: RCTBridge!) -> URL! {
        #if DEBUG
        return RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
        #else
        return Bundle.main.url(forResource: "main", withExtension: "jsbundle")
        #endif
    }
}
```

## Usage

### Swift

```swift
import RNFeedbackForm

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Create a button to show feedback form
        let feedbackButton = UIButton(type: .system)
        feedbackButton.setTitle("Give Feedback", for: .normal)
        feedbackButton.addTarget(self, action: #selector(showFeedbackForm), for: .touchUpInside)
        // ... add button to view
    }
    
    @objc func showFeedbackForm() {
        // Optional configuration
        let config: [String: Any] = [
            "primaryColor": "#007AFF"
        ]
        
        // Show the feedback form
        RNFeedbackFormModule().showFeedbackForm(config, resolver: { _ in
            print("Feedback form shown")
        }, rejecter: { _, message, _ in
            print("Error: \(message ?? "Unknown error")")
        })
        
        // Listen for feedback submission
        RNFeedbackFormModule().addListener("onFeedbackSubmitted")
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleFeedbackSubmitted(_:)),
            name: NSNotification.Name("onFeedbackSubmitted"),
            object: nil
        )
    }
    
    @objc func handleFeedbackSubmitted(_ notification: Notification) {
        if let feedbackData = notification.userInfo as? [String: Any] {
            print("Feedback received:", feedbackData)
            // Process the feedback
            // feedbackData contains: name, email, rating, feedback, timestamp
        }
    }
}
```

### Objective-C

```objective-c
#import "RNFeedbackFormModule.h"

@implementation ViewController

- (void)showFeedbackForm {
    NSDictionary *config = @{
        @"primaryColor": @"#007AFF"
    };
    
    RNFeedbackFormModule *feedbackModule = [[RNFeedbackFormModule alloc] init];
    
    [feedbackModule showFeedbackForm:config
                            resolver:^(id result) {
        NSLog(@"Feedback form shown");
    } rejecter:^(NSString *code, NSString *message, NSError *error) {
        NSLog(@"Error: %@", message);
    }];
    
    // Listen for feedback submission
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(handleFeedbackSubmitted:)
                                                 name:@"onFeedbackSubmitted"
                                               object:nil];
}

- (void)handleFeedbackSubmitted:(NSNotification *)notification {
    NSDictionary *feedbackData = notification.userInfo;
    NSLog(@"Feedback received: %@", feedbackData);
}

@end
```

## Feedback Data Structure

When feedback is submitted, you'll receive a dictionary with the following structure:

```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "rating": 5,
  "feedback": "Great app!",
  "timestamp": "2025-12-06T10:30:00.000Z"
}
```

## Customization

You can customize the feedback form by passing a configuration object:

```swift
let config: [String: Any] = [
    "primaryColor": "#FF5722"  // Hex color for buttons and stars
]
```

## API Reference

### Methods

#### `showFeedbackForm(config, resolver, rejecter)`
Shows the feedback form as a modal.

**Parameters:**
- `config` (Dictionary): Configuration options
- `resolver` (Block): Success callback
- `rejecter` (Block): Error callback

#### `dismissFeedbackForm(resolver, rejecter)`
Dismisses the feedback form programmatically.

### Events

#### `onFeedbackSubmitted`
Fired when the user submits feedback.

**Payload:** Dictionary containing name, email, rating, feedback, and timestamp

#### `onFeedbackDismissed`
Fired when the feedback form is dismissed without submission.

## Running the React Native Bundler

During development, you'll need to run the Metro bundler:

```bash
npx react-native start
```

For production, create a release bundle:

```bash
npx react-native bundle \
  --entry-file index.js \
  --platform ios \
  --dev false \
  --bundle-output ios/main.jsbundle \
  --assets-dest ios
```

## Example Project

Check out the `example` folder for a complete integration example.

## Troubleshooting

### "RNFeedbackFormModule is not available"
- Make sure you've installed the pod/package
- Verify the React Native bridge is properly initialized
- Check that the Metro bundler is running

### Build errors
- Clean your build folder: **Product > Clean Build Folder** in Xcode
- Delete `Pods` folder and `Podfile.lock`, then run `pod install` again
- Make sure your iOS deployment target is 12.0+

## License

MIT

## Contributing

Contributions are welcome! Please open an issue or submit a pull request.

## Support

For issues and feature requests, please use the GitHub issue tracker.
