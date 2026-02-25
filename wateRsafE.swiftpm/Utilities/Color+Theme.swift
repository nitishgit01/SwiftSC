// Color+Theme.swift
// WaterSafe

import SwiftUI

extension Color {
    // Primary palette
    static let appBlue = Color(red: 0.102, green: 0.227, blue: 0.361) // #1A3A5C deep navy blue
    static let appOrange = Color(red: 0.910, green: 0.408, blue: 0.039) // #E8680A emergency orange
    static let appBackground = Color(UIColor.systemBackground)
    
    // Risk level palette
    static let riskLow = Color(red: 0.180, green: 0.490, blue: 0.196) // #2E7D32 forest green
    static let riskMedium = Color(red: 0.976, green: 0.659, blue: 0.145) // #F9A825 amber
    static let riskHigh = Color(red: 0.776, green: 0.157, blue: 0.157) // #C62828 deep red
    
    // Text palette (semantic, respects dark mode)
    static let primaryText = Color(UIColor.label)
    static let secondaryText = Color(UIColor.secondaryLabel)
    static let tertiaryText = Color(UIColor.tertiaryLabel)
    
    // Effectiveness colors
    static func effectivenessColor(for level: String) -> Color {
        switch level.lowercased() {
        case "high":
            return .riskLow
        case "medium":
            return .riskMedium
        case "low":
            return .riskHigh
        default:
            return .secondaryText
        }
    }
}
