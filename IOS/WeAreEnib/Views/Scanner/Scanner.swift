//
//  Scanner.swift
//  WeLoveS4P
//
//  Created by Charles on 07/05/2024.
//

import SwiftUI
import AVKit

struct Scanner: View {
    
    @Binding var viewPath : NavigationPath
    
    /// QR Code scanner properties
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismissSheet
    @State private var geometryReaderWidth : CGFloat = .init()
    @State private var isScanning : Bool = false
    @State private var isScanned : Bool = false
    @State private var session : AVCaptureSession = .init()
    @State private var cameraPermission : Permission = .idle
    
    /// QR Scanner AV Output
    @State private var qrOutput : AVCaptureMetadataOutput = .init()
    
    /// Error properties
    @State private var errorMessage : String = ""
    @State private var showError : Bool = false
    @Environment(\.openURL) private var openURL
    
    /// Camera qr output delegate
    @StateObject private var qrDelegate = QR_scanner_delegate()
    
    var body: some View {
        VStack (spacing: 8) {
            
            ZStack {
                
                Button(action: {
                    Haptics.shared.play(.light)
                    dismissSheet()
                }, label: {
                    Image(systemName: "xmark")
                        .font(.title)
                        .foregroundStyle(Color.app_black)
                })
                .hAlign(.leading)
                
                VStack {
                    Text("Placer le QR code dans la zone")
                        .font(.title3)
                        .foregroundStyle(Color.black.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    
                    Text("Le scan sera automatique")
                        .font(.callout)
                        .foregroundStyle(Color.gray)
                }
            }
            
            // Scanner
            GeometryReader { proxy in
                let size = proxy.size
                
                ZStack {
                    Camera(frameWidth: $geometryReaderWidth, session: $session)
                        .scaleEffect(0.97)
                        .overlay {
                            if isScanned {
                                Rectangle()
                                    .frame(width: size.width, height: size.width)
                                    .background(.ultraThinMaterial)
                            }
                        }
                    
                    Image(systemName: "checkmark.square.fill")
                        .resizable()
                        .frame(width: size.width, height: size.width)
                        .scaleEffect(0.6)
                        .foregroundStyle(.ultraThickMaterial)
                        .opacity(isScanned ? 0.9 : 0.0)
                    
                    ForEach(0...3, id:\.self) { index in
                        let rotation = Double(index) * 90
                        var color : Color {
                            switch index {
                            case 0:
                                return .app_pink
                            case 1:
                                return .app_red
                            case 2:
                                return .app_orange
                            case 3:
                                return .app_blue
                            default:
                                return .app_black
                            }
                        }
                        
                        RoundedRectangle(cornerRadius: 2, style: .circular)
                            .trim(from: 0.61, to: 0.64)
                            .stroke(color, style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
                            .rotationEffect(.init(degrees: rotation))
                    }
                }
                .frame(width: size.width, height: size.width)
                // Scanner animation
                .overlay (alignment: .top) {
                    Rectangle()
                        .fill(Color.app_black)
                        .cornerRadius(3.0)
                        .frame(height: 2.5)
                        .scaleEffect(0.93)
                        .shadow(color: .black.opacity(0.6), radius: 6, x:0, y: isScanning ? 6 : -6)
                        .offset(y: isScanning ? size.width * 0.95 : size.width - (size.width * 0.95))
                }
                .hAlign(.center)
            }
            .modifier(GetWidthModifier(width: $geometryReaderWidth))
            .padding(.top, 20)
            .padding(.horizontal, 45)
            
            Spacer(minLength: 15)
        }
        .padding(15)
        .onAppear(perform: checkCameraPermission)
        .onDisappear(perform: { session.stopRunning() })
        .alert(errorMessage, isPresented: $showError) {
            if cameraPermission == .denied {
                Button("Réglages") {
                    let settingsString = UIApplication.openSettingsURLString
                    if let settingsURL = URL(string: settingsString) {
                        /// Opening App's Settings, Using openURL SwiftUI API
                        openURL(settingsURL)
                    }
                }
                
                Button("Cancel", role: .cancel) {}
            }
        }
        .onChange(of: qrDelegate.scannedCode) { newValue in
            if let code = newValue {
                processData(code)
            }
        }
    }
    
    /// Activating scanner animation method
    private func activateScannerAnimation() {
        withAnimation(.easeInOut(duration: 1.5).delay(0.1).repeatForever(autoreverses: true)) {
            isScanning = true
        }
    }
    
    /// De-activating scanner animation method
    private func deActivateScannerAnimation() {
        withAnimation(.easeInOut(duration: 1.5)) {
            isScanning = false
        }
    }
    
    /// Checking camera permission
    private func checkCameraPermission() {
        Task {
            switch AVCaptureDevice.authorizationStatus(for: .video) {
            case .authorized:
                cameraPermission = .approved
                setupCamera()
            case .notDetermined:
                /// Requesting camera access
                if await AVCaptureDevice.requestAccess(for: .video) {
                    cameraPermission = .approved
                    setupCamera()
                } else {
                    cameraPermission = .denied
                    ///  Presenting error message
                    presentError("Autorisez l'accès à la caméra pour scanner des QR codes")
                }
            case .denied, .restricted:
                cameraPermission = .denied
                presentError("Autorisez l'accès à la caméra pour scanner des QR codes")
            default: break
            }
        }
    }
    
    /// Setting up camera
    private func setupCamera() {
        
        do {
            /// Finding back camera
            guard let device = AVCaptureDevice.DiscoverySession(deviceTypes: [.builtInWideAngleCamera], mediaType: .video, position: .back).devices.first else {
                presentError("Appareil photo non trouvé")
                return
            }
            
            /// Camera input
            let input = try AVCaptureDeviceInput(device: device)
            
            /// For Extra saftey
            /// Checking whether input & output can be added to the session
            guard session.canAddInput(input), session.canAddOutput(qrOutput) else {
                presentError("Unknow input/output error")
                return
            }
            
            /// Adding input & output to camera session
            session.beginConfiguration()
            session.addInput(input)
            session.addOutput(qrOutput)
            
            /// Setting output config to read qr codes
            qrOutput.metadataObjectTypes = [.qr]
            
            /// Adding delegate to retreive the fetched qr code from camera
            qrOutput.setMetadataObjectsDelegate(qrDelegate, queue: .main)
            session.commitConfiguration()
            
            /// Note : session must be started on background thread
            DispatchQueue.global(qos: .background).async {
                session.startRunning()
            }
            
            activateScannerAnimation()
            
        } catch {
            presentError(error.localizedDescription)
        }
    }
    
    /// Presenting error
    private func presentError(_ message: String) {
        errorMessage = message
        showError = true
    }
    
    /// Process qr code data
    private func processData(_ data : String) {
        //session.stopRunning()
        deActivateScannerAnimation()
        
        let nouvelID = IdScanned(context: viewContext)
        nouvelID.id = data
        print("Scanned : \(data)")
        
        do {
            try viewContext.save()
            if let person = People.allPeople.first(where: {$0.id == data}) {
                viewPath.append(person)
            }
        } catch {
            // Gérer l'erreur ici
            print(error.localizedDescription)
        }
        
        withAnimation(.easeInOut) {
            isScanned = true
            Haptics.shared.notify(.success)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            dismissSheet()
        }
    }
}

struct GetWidthModifier: ViewModifier {
    @Binding var width: CGFloat

    func body(content: Content) -> some View {
        content.background(
            GeometryReader { geo -> Color in
                DispatchQueue.main.async {
                    width = geo.size.width
                }
                return Color.clear
            }
        )
    }
}

#Preview {
    Scanner(viewPath: .constant(NavigationPath()))
}
