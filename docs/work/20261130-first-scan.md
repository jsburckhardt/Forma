# First scan: live LiDAR mesh reconstruction on iPhone

Issue: #1

## Goal
The owner walks around the backyard holding the iPhone 18 Pro and sees the environment's geometry reconstructed continuously as a mesh over the live camera feed (PRD Slice 1).

## Acceptance criteria
To be agreed after the Slice 0 feasibility spike.

## Contracts
To be agreed after the Slice 0 feasibility spike.

## Constraints
- Native Swift, SwiftUI, ARKit, RealityKit; no third-party dependencies.
- Built with Xcode 26.x on an Intel MacBookPro16,1 (macOS 26.7.1); Xcode 27 does not run on Intel Macs.
- Deployment target iOS 26.0; target device iPhone 18 Pro running iOS 27.
- Free Apple Personal Team signing; no paid services; offline operation.

## Out of scope
Persistence, projects, export and recording of observations (PRD Slices 2+).

## Decisions
| # | Decision | Rationale | Decided by | ADR |
|---|---|---|---|---|
| D1 | Run Slice 0 as an approved spike before the Slice 1 delivery | Toolchain support for this Mac and device is unverified | owner | - |
| D2 | Committed Xcode app project plus a local Swift package `FormaKit` for engines | ARKit-independent engines are testable on the Mac with `swift test` | owner | ADR candidate |
| D3 | App name `Forma`, bundle ID `com.jsburckhardt.forma` | Matches the repository | owner | - |
| D4 | Deployment target iOS 26.0 | Owner asked for 27.0, but only Xcode 26 runs on this Intel Mac and it ships the iOS 26 SDK | owner | ADR candidate |

## Open questions and spikes
- Slice 0 feasibility: [docs/spikes/20261130-slice0-feasibility.md](../spikes/20261130-slice0-feasibility.md). Can Xcode 26.x install and run apps on an iOS 27 device?

## Tasks
None

## Status
aligning
