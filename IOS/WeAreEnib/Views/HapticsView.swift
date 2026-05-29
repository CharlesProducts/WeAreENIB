//
//  Test.swift
//  WeLoveS4P
//
//  Created by Charles on 08/05/2024.
//

import SwiftUI

struct HapticsView: View {
    var body: some View {
        ScrollView(.vertical) {
            VStack {
                Button("Play heavy") {
                    Haptics.shared.play(.heavy)
                }
                
                Button("Play light") {
                    Haptics.shared.play(.light)
                }
                
                Button("Play medium") {
                    Haptics.shared.play(.medium)
                }
                
                Button("Play rigid") {
                    Haptics.shared.play(.rigid)
                }
                
                Button("Play soft") {
                    Haptics.shared.play(.soft)
                }
                
                Button("Notify error") {
                    Haptics.shared.notify(.error)
                }
                
                Button("Notify success") {
                    Haptics.shared.notify(.success)
                }
                Button("Notify warning") {
                    Haptics.shared.notify(.warning)
                }
            }
        }
    }
}

#Preview {
    HapticsView()
}
