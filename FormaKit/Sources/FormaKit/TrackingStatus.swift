/// Platform-neutral camera tracking state shown to the user while capturing.
public enum TrackingStatus: Equatable, Sendable {
    case normal
    case limited(LimitedReason)
    case notAvailable

    /// Short user-facing label, also used in logs.
    public var label: String {
        switch self {
        case .normal: "Normal"
        case .limited(let reason): "Limited – \(reason.label)"
        case .notAvailable: "Not available"
        }
    }
}

/// Why tracking is limited.
public enum LimitedReason: Equatable, Sendable {
    case initializing
    case excessiveMotion
    case insufficientFeatures
    case relocalizing

    var label: String {
        switch self {
        case .initializing: "initialising"
        case .excessiveMotion: "moving too fast"
        case .insufficientFeatures: "not enough detail"
        case .relocalizing: "relocalising"
        }
    }
}
