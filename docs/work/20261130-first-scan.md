# First scan: live LiDAR mesh reconstruction on iPhone

Issue: #1

## Goal
The owner walks around the backyard holding the iPhone 16 Pro (D8) and sees the environment's geometry reconstructed continuously as a mesh over the live camera feed (PRD Slice 1).

## Acceptance criteria
- AC1: `Forma` (`com.jsburckhardt.forma`) builds and installs on the device with commands documented in `AGENTS.md` and `docs/getting-started.md` | evidence: build and install output
- AC2: The app opens to the live camera feed with a Start/Stop control; Start runs world tracking with scene depth and mesh reconstruction, Stop pauses the session | evidence: on-device screenshot
- AC3: The reconstructed mesh is overlaid on the camera feed and grows while walking | evidence: screenshot or video of a backyard walk on the iPhone 16 Pro (D8)
- AC4: Tracking state is shown as a readable label: Normal; Limited with reason (initialising, excessive motion, insufficient features, relocalising); Not available | evidence: `swift test` plus on-device screenshot
- AC5: On a device without LiDAR, or the simulator, the app shows a clear "LiDAR required" message and does not crash | evidence: simulator screenshot
- AC6: Unified logging records session start/stop, tracking-state transitions and mesh anchor update counts, with no images or coordinates | evidence: device `log collect` archive read with `log show`
- AC7: `FormaKit` tests run on the Mac with `swift test` and cover tracking-label mapping | evidence: `swift test` output

## Contracts
- `FormaKit` is a local Swift package with no ARKit or UIKit dependency, so it builds and tests on macOS.
- `FormaKit.TrackingStatus`: platform-neutral tracking state (`normal`, `limited(reason)`, `notAvailable`) with a user-facing label.
- The app target owns ARKit/RealityKit integration and maps `ARCamera.TrackingState` to `TrackingStatus`.
- Logging subsystem `com.jsburckhardt.forma`; categories per module.

## Constraints
- Native Swift, SwiftUI, ARKit, RealityKit; no third-party dependencies.
- Built with Xcode 26.x on an Intel MacBookPro16,1 (macOS 26.7.1); Xcode 27 does not run on Intel Macs.
- Deployment target iOS 26.0; development and acceptance device iPhone 16 Pro on iOS 27.2.1 (D8). The iPhone 18 Pro is unreachable from Xcode 26.6 (#3).
- Free Apple Personal Team signing; no paid services; offline operation.

## Out of scope
Pause/resume, persistence, projects, point clouds, coverage estimation, view-mode switching, recording of observations and export (PRD Slices 2+).

## Decisions
| # | Decision | Rationale | Decided by | ADR |
|---|---|---|---|---|
| D1 | Run Slice 0 as an approved spike before the Slice 1 delivery | Toolchain support for this Mac and device is unverified | owner | - |
| D2 | Committed Xcode app project plus a local Swift package `FormaKit` for engines | ARKit-independent engines are testable on the Mac with `swift test` | owner | [ADR](../architecture/adr/20261201-app-plus-formakit-package.md) |
| D3 | App name `Forma`, bundle ID `com.jsburckhardt.forma` | Matches the repository | owner | - |
| D4 | Deployment target iOS 26.0 | Owner asked for 27.0, but only Xcode 26 runs on this Intel Mac and it ships the iOS 26 SDK | owner | [ADR](../architecture/adr/20261201-xcode-26-ios-26-personal-team.md) |
| D5 | Develop on the iPhone 16 Pro; run AC3 acceptance on the iPhone 18 Pro | Same LiDAR family; the 18 Pro is the owner's daily phone | owner | - |
| D8 | Accept on the iPhone 16 Pro; defer iPhone 18 Pro deployment to #3 (supersedes D5 for acceptance) | Xcode 26.6 has no developer disk image for the iPhone 18 chip; Xcode 27 needs Apple silicon | owner | [ADR](../architecture/adr/20261201-iphone-16-pro-dev-and-acceptance-device.md) |
| D7 | Start the capture session automatically when the capture screen appears | AC2 requires opening to the live camera feed | delegated | - |
| D6 | Onboarding PR from `chore/soft-factory-v3`; Slice 1 on `feat/1-first-scan` with its own PR closing #1 | One purpose per PR | owner | - |

## Open questions and spikes
- Slice 0 feasibility: [docs/spikes/20261130-slice0-feasibility.md](../spikes/20261130-slice0-feasibility.md). Resolved: all exit conditions met.

## Tasks
### T1 Forma app and FormaKit build, test and install from documented commands
- Tier: direct
- ACs: AC1
- Depends on: None
- Contracts: provides `Forma.xcodeproj` app target and `FormaKit` package with test target
- Write scope: `Forma/`, `Forma.xcodeproj/`, `FormaKit/`, `AGENTS.md`, `docs/getting-started.md`, `docs/architecture/adr/`, `docs/index.md`, `llms.txt`, `.gitignore`
- Shared files: `docs/architecture/decisions.md` (union merge)
- Resources: None
- Checks: `xcodebuild` device build; `swift test --package-path FormaKit`
- Docs: `docs/getting-started.md`; ADRs for toolchain and project structure
- Status: integrated
- Worker: None

### T2 Live LiDAR mesh overlay with readable tracking status
- Tier: full
- ACs: AC2, AC3, AC4, AC5, AC6, AC7
- Depends on: T1
- Contracts: provides `FormaKit.TrackingStatus`; consumes the T1 project layout
- Write scope: `Forma/`, `FormaKit/Sources/`, `FormaKit/Tests/`, `docs/architecture/components/spatial-capture-engine.md`
- Shared files: `docs/architecture/decisions.md` (union merge)
- Resources: None
- Checks: `swift test --package-path FormaKit`; `xcodebuild` device build; simulator build
- Docs: `docs/architecture/components/spatial-capture-engine.md`
- Status: integrated
- Worker: branch `factory/T2`, base 4e4fe44, head 2310c08 (one repair round); run without `worker.sh` because it needs `setsid`, absent on macOS

## Status
pr-open
