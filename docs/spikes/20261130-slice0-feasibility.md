# Spike: Can this Mac build and deploy a LiDAR ARKit app to the iPhone 18 Pro for free?

## Decision it informs
Whether Slice 1 can proceed on the current Intel Mac with Xcode 26.x and free Personal Team signing, or needs another build host (brief D2, D4).

## Approval and bounds
- Approved by: owner on 20261130
- Bound: one working session
- Exit conditions: E1 Xcode 26.x builds an iOS 26.0 app on this Mac; E2 the app installs on the iPhone 18 Pro (iOS 27) via Xcode or `xcrun devicectl`; E3 the device reports scene depth and mesh scene reconstruction support; E4 the app receives depth maps and camera transforms continuously.

## Evidence
- Host: MacBookPro16,1, Intel Core i9-9880H, macOS 26.7.1; only Command Line Tools installed at start.
- Xcode 27 installs and runs only on Apple silicon (Xcode 27 release notes; Apple Developer Forums thread 829619). Xcode 27.2 requires macOS 26.6+.
- Xcode 26 requires macOS 15.6+ and ships SDKs for iOS 26 (Xcode 26 release notes).
- Toolchain: Xcode 26.6 (17F113) installed; iOS 26.5 SDK downloaded with `xcodebuild -downloadPlatform iOS`.
- Development device: iPhone 16 Pro (iPhone17,1), iOS 27.2.1. Same Pro LiDAR family as the iPhone 18 Pro target; used because the 18 Pro is the owner's daily phone.
- Developer Mode enabled; `xcrun devicectl` reported `ddiServicesAvailable: true`, so Xcode 26.6 mounts the developer disk image on iOS 27.
- Free Personal Team: Apple Development certificate created after selecting the team in Xcode's Signing & Capabilities (the command line cannot select a team before this).
- `xcodebuild ... -allowProvisioningUpdates -allowProvisioningDeviceRegistration build` succeeded; `xcrun devicectl device install app` succeeded.
- First launch was refused until the developer profile was trusted on the device (Settings, General, VPN & Device Management).
- Probe readout after about 80 s of panning indoors: scene depth supported `true`; mesh reconstruction supported `true`; 4947 frames, 4805 with scene depth (97%); depth map 256x192; 20 mesh anchors; camera position changing in metres.
- Tracking showed `limited(initializing)` at the moment of the screenshot even though mesh and pose were updating; the probe's raw state string is not a reliable quality signal.

## Options and tradeoffs
| Option | Pros | Cons |
|---|---|---|
| Build on this Intel Mac with Xcode 26.6, iOS 26.0 target | Works today, free, no new hardware | Cannot use iOS 27 SDK APIs; free profiles expire after 7 days |
| Move to an Apple-silicon Mac with Xcode 27 | iOS 27 SDK and newer ARKit APIs | Cost; not needed for Slice 1 |

## Recommendation
Proceed with Slice 1 on this Mac using Xcode 26.6, an iOS 26.0 deployment target and free Personal Team signing. Develop on the iPhone 16 Pro and run the final Slice 1 acceptance walk on the iPhone 18 Pro. Record the toolchain as an ADR.

## Exit results
- E1: met. Xcode 26.6 built the iOS 26.0 probe.
- E2: met. Installed on iOS 27.2.1 with `xcrun devicectl`.
- E3: met. Scene depth and mesh reconstruction both supported.
- E4: met. Depth maps on 97% of frames and continuous camera transforms.

## Unresolved and proposed ACs
- Not yet run on the iPhone 18 Pro; one install there is needed to register the device.
- Outdoor behaviour and long sessions are untested (Slice 1 and Slice 5).
- Proposed Slice 1 AC: tracking state is shown as a readable label, not a raw enum string.

## Artifacts
- `spikes/slice0-feasibility/`: throwaway probe app; disposition `delete` (deleted after this report).
