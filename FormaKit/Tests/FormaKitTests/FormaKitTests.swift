import Testing
@testable import FormaKit

@Suite("TrackingStatus labels")
struct TrackingStatusTests {
    @Test(arguments: [
        (TrackingStatus.normal, "Normal"),
        (.limited(.initializing), "Limited – initialising"),
        (.limited(.excessiveMotion), "Limited – moving too fast"),
        (.limited(.insufficientFeatures), "Limited – not enough detail"),
        (.limited(.relocalizing), "Limited – relocalising"),
        (.notAvailable, "Not available"),
    ])
    func label(status: TrackingStatus, expected: String) {
        #expect(status.label == expected)
    }

    @Test func distinguishesLimitedReasons() {
        #expect(TrackingStatus.limited(.initializing) != .limited(.relocalizing))
    }
}
