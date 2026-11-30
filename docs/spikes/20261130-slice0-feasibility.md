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
- Device probes: pending.

## Options and tradeoffs
None

## Recommendation
None

## Exit results
- E1: unknown
- E2: unknown
- E3: unknown
- E4: unknown

## Unresolved and proposed ACs
None

## Artifacts
- `spikes/slice0-feasibility/`: throwaway probe app; disposition `delete`.
