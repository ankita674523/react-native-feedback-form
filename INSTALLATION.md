# Publishing to GitHub and Installing via CocoaPods

## Step 1: Create GitHub Repository

1. Go to [GitHub](https://github.com) and log in to your account

2. Click the **+** icon in the top right corner and select **New repository**

3. Fill in the repository details:
   - **Repository name**: `react-native-feedback-form`
   - **Description**: "A React Native feedback form component for iOS integration"
   - **Public** or **Private**: Choose based on your preference
   - **Do NOT** initialize with README, .gitignore, or license (we already have these)

4. Click **Create repository**

## Step 2: Update Repository URLs

Before pushing, update the GitHub username in these files:

1. **package.json** - Replace `YOUR_USERNAME` with your GitHub username
2. **RNFeedbackForm.podspec** - Replace `YOUR_USERNAME` with your GitHub username
3. **README.md** - Update any example URLs with your GitHub username

Example: If your GitHub username is `johndoe`, change:
```
https://github.com/YOUR_USERNAME/react-native-feedback-form.git
```
to:
```
https://github.com/johndoe/react-native-feedback-form.git
```

## Step 3: Push to GitHub

Run these commands in your terminal:

```bash
cd /Users/vip/Documents/IntegrationOfReactNative

# Add all files to git
git add .

# Create your first commit
git commit -m "Initial commit: React Native Feedback Form"

# Add your GitHub repository as remote
# Replace YOUR_USERNAME with your actual GitHub username
git remote add origin https://github.com/YOUR_USERNAME/react-native-feedback-form.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 4: Create a Release Tag

For CocoaPods to work properly, you need to create a release tag:

```bash
# Create and push version tag
git tag v1.0.0
git push origin v1.0.0
```

## Step 5: Install via CocoaPods in Your iOS Project

### Option A: Local Development (Before Publishing)

If you want to test locally before publishing to GitHub:

1. In your iOS project's `Podfile`, add:
```ruby
pod 'RNFeedbackForm', :path => '/Users/vip/Documents/IntegrationOfReactNative'
```

2. Install:
```bash
cd your-ios-project/ios
pod install
```

### Option B: From GitHub (After Publishing)

Once your repository is on GitHub with a release tag:

1. In your iOS project's `Podfile`, add:
```ruby
pod 'RNFeedbackForm', :git => 'https://github.com/YOUR_USERNAME/react-native-feedback-form.git', :tag => 'v1.0.0'
```

2. Install:
```bash
cd your-ios-project/ios
pod install
```

### Option C: Publish to CocoaPods Trunk (Public Distribution)

To make your pod available via `pod 'RNFeedbackForm'` without specifying git URL:

1. **Register for CocoaPods Trunk** (one-time setup):
```bash
pod trunk register your.email@example.com 'Your Name' --description='MacBook Pro'
```
Check your email and click the verification link.

2. **Validate your podspec**:
```bash
cd /Users/vip/Documents/IntegrationOfReactNative
pod spec lint RNFeedbackForm.podspec --allow-warnings
```

3. **Publish to CocoaPods**:
```bash
pod trunk push RNFeedbackForm.podspec --allow-warnings
```

4. **Now users can install with**:
```ruby
pod 'RNFeedbackForm'
```

## Step 6: Verify Installation

After running `pod install`:

1. Open the `.xcworkspace` file (NOT `.xcodeproj`):
```bash
open YourProject.xcworkspace
```

2. Build your project in Xcode (Cmd+B)

3. Import and use the module:
```swift
import RNFeedbackForm
```

## Complete iOS Integration Example

### 1. Update your Podfile

```ruby
require_relative '../node_modules/react-native/scripts/react_native_pods'

platform :ios, '12.0'

target 'YourApp' do
  use_react_native!(
    :path => '../node_modules/react-native',
    :hermes_enabled => false
  )
  
  # Add the feedback form
  pod 'RNFeedbackForm', :git => 'https://github.com/YOUR_USERNAME/react-native-feedback-form.git', :tag => 'v1.0.0'
  
  post_install do |installer|
    react_native_post_install(installer)
  end
end
```

### 2. Install Dependencies

```bash
cd ios
pod install
cd ..
```

### 3. Start Metro Bundler

In your project root:
```bash
npx react-native start
```

### 4. Use in Your iOS App

```swift
import UIKit
import RNFeedbackForm

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let button = UIButton(type: .system)
        button.setTitle("Give Feedback", for: .normal)
        button.addTarget(self, action: #selector(showFeedback), for: .touchUpInside)
        // Add button to view...
    }
    
    @objc func showFeedback() {
        let config: [String: Any] = ["primaryColor": "#007AFF"]
        
        RNFeedbackFormModule().showFeedbackForm(config,
            resolver: { _ in print("Form shown") },
            rejecter: { _, msg, _ in print("Error: \\(msg ?? "")") }
        )
    }
}
```

## Troubleshooting

### "Module not found"
- Make sure you opened the `.xcworkspace` file, not `.xcodeproj`
- Run `pod install` again
- Clean build folder: Product > Clean Build Folder

### "React/RCTBridgeModule.h not found"
- Make sure React Native is properly installed in node_modules
- Check that your Podfile includes `use_react_native!`

### Metro bundler not connecting
- Make sure `npx react-native start` is running
- Check that your `index.js` is in the project root
- Verify AppDelegate has the correct bridge configuration

## Next Steps

- ⭐ Star your repository on GitHub
- 📝 Update the README with screenshots
- 🧪 Add unit tests
- 📱 Create an example iOS app
- 🎨 Add more customization options
- 📦 Consider publishing to npm as well

## Support

If you encounter any issues, please open an issue on GitHub:
https://github.com/YOUR_USERNAME/react-native-feedback-form/issues
