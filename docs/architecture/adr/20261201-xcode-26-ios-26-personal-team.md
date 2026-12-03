# Build with Xcode 26, target iOS 26.0 and sign with a free Personal Team

- Status: accepted
- Date: 20261201
- Source: docs/work/20261130-first-scan.md D4; docs/spikes/20261130-slice0-feasibility.md

## Context
The development Mac is an Intel MacBookPro16,1 on macOS 26.7.1. Xcode 27 runs only on Apple silicon, so Xcode 26.6 (iOS 26.5 SDK) is the newest usable toolchain. The PRD forbids paid services. The Slice 0 spike showed Xcode 26.6 builds, signs with a free Personal Team and installs on iOS 27 devices with working LiDAR depth and mesh reconstruction.

## Decision
Build with Xcode 26.x, set the deployment target to iOS 26.0, use only iOS 26 SDK APIs, and sign with automatic signing on the owner's free Personal Team.

## Consequences
- The app runs on iOS 26 and 27 LiDAR iPhones without new hardware or cost.
- iOS 27-only ARKit/RealityKit APIs are unavailable until the build host moves to Apple silicon and this ADR is superseded.
- Installed builds expire after 7 days and must be reinstalled from the Mac.

## Alternatives considered
- Target iOS 27.0: not buildable with Xcode 26.
- Apple-silicon Mac with Xcode 27: cost; not needed for the first slices.
- Paid Developer Program: violates the zero-cost constraint.
