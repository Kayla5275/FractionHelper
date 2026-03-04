import SwiftUI
import ARKit
import SceneKit

struct ARViewContainer: UIViewRepresentable {
    
    @Binding var fraction: String
    
    func makeUIView(context: Context) -> ARSCNView {
        let sceneView = ARSCNView(frame: .zero)
        
        let config = ARWorldTrackingConfiguration()
        config.planeDetection = [.horizontal]
        sceneView.session.run(config)
        
        sceneView.autoenablesDefaultLighting = true
        sceneView.automaticallyUpdatesLighting = true
        
        sceneView.scene = SCNScene()
        
        return sceneView
    }
    
    func updateUIView(_ sceneView: ARSCNView, context: Context) {
        showFraction(in: sceneView)
    }
    
    private func showFraction(in sceneView: ARSCNView) {
        
        guard let (numerator, denominator) = parseFraction(fraction) else { return }
        
        // Remove old pie
        sceneView.scene.rootNode.childNodes.forEach { $0.removeFromParentNode() }
        
        let pieNode = SCNNode()
        
        let radius: CGFloat = 0.1
        let height: CGFloat = 0.02
        let anglePerSlice = CGFloat.pi * 2 / CGFloat(denominator)
        
        for i in 0..<denominator {
            
            let startAngle = CGFloat(i) * anglePerSlice
            let endAngle = startAngle + anglePerSlice
            
            let path = UIBezierPath()
            path.move(to: .zero)
            path.addArc(withCenter: .zero,
                        radius: radius,
                        startAngle: startAngle,
                        endAngle: endAngle,
                        clockwise: true)
            path.close()
            
            let shape = SCNShape(path: path, extrusionDepth: height)
            shape.firstMaterial = SCNMaterial()
            shape.firstMaterial?.lightingModel = .physicallyBased
            shape.firstMaterial?.isDoubleSided = false
            
            if i < numerator {
                shape.firstMaterial?.diffuse.contents = UIColor.systemBlue
            } else {
                shape.firstMaterial?.diffuse.contents = UIColor.systemGray4
                shape.firstMaterial?.transparency = 0.6
                shape.firstMaterial?.readsFromDepthBuffer = false
            }
            
            shape.firstMaterial?.isDoubleSided = true
            
            let sliceNode = SCNNode(geometry: shape)
            sliceNode.eulerAngles.x = -.pi / 2
            sliceNode.position.z = Float(i) * 0.0005
            
            pieNode.addChildNode(sliceNode)
        }
        
        pieNode.position = SCNVector3(0, 0, -0.5)
        
        sceneView.scene.rootNode.addChildNode(pieNode)
    }
    
    private func parseFraction(_ text: String) -> (Int, Int)? {
        let components = text.split(separator: "/")
        guard components.count == 2,
              let numerator = Int(components[0]),
              let denominator = Int(components[1]),
              denominator > 0,
              numerator <= denominator else {
            return nil
        }
        return (numerator, denominator)
    }
}
