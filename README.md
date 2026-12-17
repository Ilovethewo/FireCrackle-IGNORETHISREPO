# FireCrackle

A free UIKit-based iOS remote-control project for Amazon Fire TV.

## Project status

This repository contains the initial iOS app scaffold and a GitHub Actions build workflow. The current screen is a UI prototype: device discovery and remote-control transport are not implemented yet.

## Requirements

- Xcode 15 or newer
- iOS 14.0+
- XcodeGen

## Build locally

```sh
brew install xcodegen
xcodegen generate
xcodebuild -project FireCrackle.xcodeproj -scheme FireCrackle -sdk iphoneos -configuration Release CODE_SIGNING_ALLOWED=NO build
```

## Cloud build

Push a commit or run the **Build FireCrackle** workflow from the Actions tab. It builds for iOS and uploads an unsigned app/IPA artifact for testing. An unsigned IPA is not guaranteed to be installable by every installer; installation compatibility will need to be tested on the target device.

## Planned features

- Discover Fire TV devices on the local network
- Direction pad and select
- Back, Home, and Menu
- Text entry keyboard
- Saved devices
- Touchpad-style navigation
