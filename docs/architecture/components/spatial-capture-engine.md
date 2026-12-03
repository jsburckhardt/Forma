# Spatial capture engine

- Code: Forma/Capture/, FormaKit/Sources/FormaKit/TrackingStatus.swift
- Status: active

## Responsibility
Runs the LiDAR world-tracking session with scene depth and mesh reconstruction, exposes start/stop and a readable tracking status to the UI, and logs session activity without images or coordinates.

## Interface
- `FormaKit.TrackingStatus` (platform-neutral, `Equatable, Sendable`): `.normal`, `.limited(LimitedReason)`, `.notAvailable`; `var label: String` gives "Normal", "Limited – initialising", "Limited – moving too fast", "Limited – not enough detail", "Limited – relocalising", "Not available".
- `FormaKit.LimitedReason`: `.initializing`, `.excessiveMotion`, `.insufficientFeatures`, `.relocalizing`.
- `CaptureController` (app, `@Observable`, main actor):
  - `init(isSupported: Bool = ARWorldTrackingConfiguration.supportsSceneReconstruction(.mesh))`
  - `let isSupported: Bool`, `private(set) var isRunning: Bool`, `private(set) var trackingStatus: TrackingStatus`
  - `let session: ARSession` (assign to the view that renders the feed)
  - `func start()`, `func stop()`
- `CaptureARView(session:)` (app): RealityKit `ARView` rendering the camera feed with the reconstructed mesh (`.showSceneUnderstanding`).
- `TrackingStatus.init(_ state: ARCamera.TrackingState)` (app): ARKit-to-FormaKit mapping.

## Invariants and errors
- `start()` runs `ARWorldTrackingConfiguration` with `sceneReconstruction = .mesh`, `frameSemantics = [.sceneDepth]`, `worldAlignment = .gravity`; it is a no-op when unsupported or already running. `stop()` pauses the session and sets status to `.notAvailable`.
- The capture screen starts the session automatically on appearance, so it opens to the live feed and mesh. Start/Stop then control the session; disappearing stops it.
- The app disables the idle timer while running and restores it on stop or session failure, allowing hands-off walking scans without auto-lock.
- Session failure logs only the public numeric error code and stops capture, restoring the Start button and `.notAvailable` status.
- When `isSupported` is false (simulator, non-LiDAR iPhone) the UI shows "LiDAR required" and never creates `CaptureARView`.
- ARKit delegate callbacks are `nonisolated`; only Sendable values (`TrackingStatus`, counts) cross to the main actor.
- Tracking and mesh callbacks queued before Stop are ignored if capture is no longer running when they reach the main actor.
- Limited reasons unknown to this build map to `.limited(.initializing)`.
- Logging (`os.Logger`, subsystem `com.jsburckhardt.forma`, category `capture`): session start/stop; tracking transitions only on change, using the label; mesh anchor counts (added/updated since last log, total) at most once per second. These diagnostics use notice level so they persist on device and can be exported locally; session failures use error level. Never images, transforms or coordinates.

## Configuration
None.

## Depends on
ARKit, RealityKit, SwiftUI, os (app target); FormaKit has no platform framework dependencies.

## Tests
- `swift test --package-path FormaKit`: `TrackingStatusTests` covers every label.
- On device: live feed, mesh overlay, tracking label and Start/Stop. Export persisted diagnostics with `sudo log collect --device-udid <UDID>`, then inspect them with `log show <archive> --predicate 'subsystem == "com.jsburckhardt.forma"'`. Mac `log stream` does not read device logs.
- Simulator: "LiDAR required" screen.

## Decisions
- [Split the iOS app from a platform-neutral FormaKit package](../adr/20261201-app-plus-formakit-package.md)
- [Build with Xcode 26, target iOS 26.0 and sign with a free Personal Team](../adr/20261201-xcode-26-ios-26-personal-team.md)
