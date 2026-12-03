import ARKit
import FormaKit
import Observation
import UIKit
import os

/// Owns the LiDAR capture session and the state the live view shows.
@Observable
final class CaptureController: NSObject {
    /// False on the simulator and on iPhones without LiDAR; the AR view must then never be created.
    let isSupported: Bool
    private(set) var isRunning = false
    private(set) var trackingStatus: TrackingStatus = .notAvailable

    @ObservationIgnored let session = ARSession()
    @ObservationIgnored private let logger = Logger(subsystem: "com.jsburckhardt.forma", category: "capture")
    @ObservationIgnored private var meshCounts = MeshCounts()
    @ObservationIgnored private var lastMeshLog = ContinuousClock.now

    init(isSupported: Bool = ARWorldTrackingConfiguration.supportsSceneReconstruction(.mesh)) {
        self.isSupported = isSupported
        super.init()
        session.delegate = self
    }

    func start() {
        guard isSupported, !isRunning else { return }
        let configuration = ARWorldTrackingConfiguration()
        configuration.sceneReconstruction = .mesh
        configuration.frameSemantics = [.sceneDepth]
        configuration.worldAlignment = .gravity
        session.run(configuration)
        isRunning = true
        UIApplication.shared.isIdleTimerDisabled = true
        logger.notice("Session started")
    }

    func stop() {
        guard isRunning else { return }
        session.pause()
        isRunning = false
        UIApplication.shared.isIdleTimerDisabled = false
        logger.notice("Session stopped")
        update(.notAvailable)
    }

    private func update(_ status: TrackingStatus) {
        guard status != trackingStatus else { return }
        trackingStatus = status
        logger.notice("Tracking: \(status.label, privacy: .public)")
    }

    private func recordMesh(added: Int, updated: Int, removed: Int) {
        guard isRunning else { return }
        meshCounts.added += added
        meshCounts.updated += updated
        meshCounts.total += added - removed
        let now = ContinuousClock.now
        guard now - lastMeshLog >= .seconds(1) else { return }
        logger.notice("Mesh anchors added: \(self.meshCounts.added, privacy: .public) updated: \(self.meshCounts.updated, privacy: .public) total: \(self.meshCounts.total, privacy: .public)")
        meshCounts.added = 0
        meshCounts.updated = 0
        lastMeshLog = now
    }
}

private struct MeshCounts {
    var added = 0
    var updated = 0
    var total = 0
}

// ARKit calls these off the main actor; only Sendable values cross to the main actor.
extension CaptureController: ARSessionDelegate {
    nonisolated func session(_ session: ARSession, cameraDidChangeTrackingState camera: ARCamera) {
        let status = TrackingStatus(camera.trackingState)
        Task { @MainActor in
            guard self.isRunning else { return }
            self.update(status)
        }
    }

    nonisolated func session(_ session: ARSession, didFailWithError error: any Error) {
        let code = (error as NSError).code
        Task { @MainActor in
            self.logger.error("Session failed with error code: \(code, privacy: .public)")
            self.stop()
        }
    }

    nonisolated func session(_ session: ARSession, didAdd anchors: [ARAnchor]) {
        let count = anchors.meshCount
        guard count > 0 else { return }
        Task { @MainActor in self.recordMesh(added: count, updated: 0, removed: 0) }
    }

    nonisolated func session(_ session: ARSession, didUpdate anchors: [ARAnchor]) {
        let count = anchors.meshCount
        guard count > 0 else { return }
        Task { @MainActor in self.recordMesh(added: 0, updated: count, removed: 0) }
    }

    nonisolated func session(_ session: ARSession, didRemove anchors: [ARAnchor]) {
        let count = anchors.meshCount
        guard count > 0 else { return }
        Task { @MainActor in self.recordMesh(added: 0, updated: 0, removed: count) }
    }
}

nonisolated private extension Array where Element == ARAnchor {
    var meshCount: Int { lazy.filter { $0 is ARMeshAnchor }.count }
}
