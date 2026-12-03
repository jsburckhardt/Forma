# Getting started

## Requirements
- Mac running macOS 15.6 or later with Xcode 26.x (Xcode 27 requires Apple silicon; see [toolchain ADR](architecture/adr/20261201-xcode-26-ios-26-personal-team.md)).
- iOS platform for Xcode: `xcodebuild -downloadPlatform iOS`.
- iPhone with LiDAR (Pro models), Developer Mode enabled, paired with the Mac. Xcode 26 cannot deploy to the iPhone 18 family; see [device ADR](architecture/adr/20261201-iphone-16-pro-dev-and-acceptance-device.md).
- An Apple ID signed in to Xcode (Settings → Accounts). The free Personal Team is enough.

## Build, test and install
```bash
swift test --package-path FormaKit
xcodebuild -project Forma.xcodeproj -scheme Forma -destination 'generic/platform=iOS' -derivedDataPath build -allowProvisioningUpdates build
xcrun devicectl list devices
xcrun devicectl device install app --device <DEVICE_ID> build/Build/Products/Debug-iphoneos/Forma.app
```

## First install on a device
1. If the device is new to your team, build once from Xcode with the device selected so it is registered.
2. On the iPhone, trust the developer profile: Settings → General → VPN & Device Management.
3. Free Personal Team profiles expire after 7 days; rebuild and reinstall to renew.

## Signing with another team
The project sets `DEVELOPMENT_TEAM` to the owner's Personal Team. Select your own team in Xcode (Forma target → Signing & Capabilities) or pass `DEVELOPMENT_TEAM=<TEAM_ID>` to `xcodebuild`.
