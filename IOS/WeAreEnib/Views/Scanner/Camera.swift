//
//  Camera.swift
//  WeLoveS4P
//
//  Created by Charles on 08/05/2024.
//

import SwiftUI
import AVKit

struct Camera : UIViewRepresentable {
    
    @Binding var frameWidth : CGFloat
    
    // Camera session
    @Binding var session : AVCaptureSession
    
    func makeUIView(context: Context) -> UIView {
        
        let view = UIViewType()
        view.backgroundColor = .clear
        
        let cameraLayer = AVCaptureVideoPreviewLayer(session: session)
        cameraLayer.frame = .init(origin: .zero, size: CGSize(width: frameWidth, height: frameWidth))
        cameraLayer.videoGravity = .resizeAspectFill
        cameraLayer.masksToBounds = true
        view.layer.addSublayer(cameraLayer)
        
        return view
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) {
        if let cameraLayer = uiView.layer.sublayers?.first {
            let frameRequired = CGSize(width: frameWidth, height: frameWidth)
            if cameraLayer.frame.size != frameRequired {
                cameraLayer.frame.size = frameRequired
            }
        }
    }
}
