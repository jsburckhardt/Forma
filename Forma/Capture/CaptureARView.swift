import ARKit
import RealityKit
import SwiftUI

/// Camera feed with the reconstructed mesh drawn over it. Create only when capture is supported.
struct CaptureARView: UIViewRepresentable {
    let session: ARSession

    func makeUIView(context: Context) -> ARView {
        let view = ARView(frame: .zero, cameraMode: .ar, automaticallyConfigureSession: false)
        view.session = session
        view.debugOptions.insert(.showSceneUnderstanding)
        return view
    }

    func updateUIView(_ uiView: ARView, context: Context) {}
}
