//
//  Extensions.swift
//  WeLoveS4P
//
//  Created by Charles on 07/05/2024.
//

import SwiftUI

extension Color {
    
    public static let app_green : Color = Color(UIColor(red: 123/255, green: 164/255, blue: 147/255, alpha: 1))
    
    public static let app_pink : Color = Color(UIColor(red: 219/255, green: 110/255, blue: 135/255, alpha: 1))
    public static let app_orange : Color = Color(UIColor(red: 230/255, green: 169/255, blue: 58/255, alpha: 1))
    public static let app_blue : Color = Color(UIColor(red: 161/255, green: 207/255, blue: 225/255, alpha: 1))
    public static let app_red : Color = Color(UIColor(red: 210/255, green: 80/255, blue: 41/255, alpha: 1))
    public static let app_black : Color = Color(UIColor(red: 53/255, green: 52/255, blue: 51/255, alpha: 1))
    
}


extension View {
    
    func disableWithOpacity(_ condition:Bool) -> some View {
        self
            .disabled(condition)
            .opacity(condition ? 0.6 : 1)
    }
    
    func hAlign(_ alignement: Alignment) -> some View {
        self
            .frame(maxWidth: .infinity, alignment: alignement)
    }
    
    func vAlign(_ alignement : Alignment) -> some View {
        self
            .frame(maxHeight: .infinity, alignment: alignement)
    }
}

extension Font {
    
    static func appFont(size: CGFloat) -> Font {
        return Font.custom("PollerOne-Regular", size: size)
    }
}
