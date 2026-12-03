import ARKit
import FormaKit

nonisolated extension TrackingStatus {
    /// Maps ARKit tracking state at the app boundary. Limited reasons added by future
    /// ARKit versions map to `.limited(.initializing)`.
    init(_ state: ARCamera.TrackingState) {
        switch state {
        case .normal: self = .normal
        case .notAvailable: self = .notAvailable
        case .limited(let reason):
            switch reason {
            case .initializing: self = .limited(.initializing)
            case .excessiveMotion: self = .limited(.excessiveMotion)
            case .insufficientFeatures: self = .limited(.insufficientFeatures)
            case .relocalizing: self = .limited(.relocalizing)
            @unknown default: self = .limited(.initializing)
            }
        }
    }
}
