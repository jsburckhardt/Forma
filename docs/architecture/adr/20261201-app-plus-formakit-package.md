# Split the iOS app from a platform-neutral FormaKit package

- Status: accepted
- Date: 20261201
- Source: docs/work/20261130-first-scan.md D2

## Context
The PRD requires deterministic, replay-tested engines (geometry, reconstruction, quality, annotations, export) that run on the Mac without a device. ARKit, RealityKit and UIKit are unavailable on macOS.

## Decision
Keep a committed `Forma.xcodeproj` app target for ARKit, RealityKit and SwiftUI integration, and put engine logic and domain types in the local Swift package `FormaKit`, which must not import ARKit, RealityKit or UIKit. The app maps platform types into `FormaKit` types at the boundary.

## Consequences
- `swift test --package-path FormaKit` runs engine tests on the Mac without a simulator or device.
- ARKit-facing code in the app target stays thin; behaviour worth testing moves into `FormaKit`.
- Adding a framework import to `FormaKit` that is unavailable on macOS breaks the Mac test command.

## Alternatives considered
- Single Xcode project: every test needs a simulator or device.
- XcodeGen/Tuist: extra tooling to install and maintain.
