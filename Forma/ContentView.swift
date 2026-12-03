import FormaKit
import SwiftUI

struct ContentView: View {
    @State private var capture = CaptureController()

    var body: some View {
        if capture.isSupported {
            CaptureScreen(capture: capture)
        } else {
            LiDARRequiredView()
        }
    }
}

private struct CaptureScreen: View {
    let capture: CaptureController

    var body: some View {
        CaptureARView(session: capture.session)
            .ignoresSafeArea()
            .onAppear { capture.start() }
            .onDisappear { capture.stop() }
            .overlay(alignment: .top) {
                Text(capture.trackingStatus.label)
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.regularMaterial, in: Capsule())
                    .padding(.top, 8)
                    .accessibilityLabel("Tracking: \(capture.trackingStatus.label)")
            }
            .overlay(alignment: .bottom) {
                Button(capture.isRunning ? "Stop" : "Start") {
                    capture.isRunning ? capture.stop() : capture.start()
                }
                .font(.title2.bold())
                .buttonStyle(.borderedProminent)
                .tint(capture.isRunning ? .red : .accentColor)
                .padding(.bottom, 32)
            }
    }
}

private struct LiDARRequiredView: View {
    var body: some View {
        ContentUnavailableView(
            "LiDAR required",
            systemImage: "camera.metering.unknown",
            description: Text("Forma needs an iPhone Pro with a LiDAR scanner to reconstruct your space. This device or simulator has no LiDAR.")
        )
    }
}
