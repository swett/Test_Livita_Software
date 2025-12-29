//
//  ColorExtension.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation
import SwiftUI

extension Color {
    init(hex: String) {
        var cleanHexCode = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        cleanHexCode = cleanHexCode.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        
        Scanner(string: cleanHexCode).scanHexInt64(&rgb)
        
        let redValue = Double((rgb >> 16) & 0xFF) / 255.0
        let greenValue = Double((rgb >> 8) & 0xFF) / 255.0
        let blueValue = Double(rgb & 0xFF) / 255.0
        self.init(red: redValue, green: greenValue, blue: blueValue)
    }
}

extension Color {
    static let theme = ColorTheme()
}


struct ColorTheme {
    let colorFFFFFF = Color(hex: "#FFFFFF")
    let color000000 = Color(hex: "#000000")
    let color1D1D1D = Color(hex: "#1D1D1D")
    let color0E0E0E = Color(hex: "#0E0E0E")
    let colorB9B9B9 = Color(hex: "#B9B9B9")
    let color101010 = Color(hex: "#101010")
}

