// RiskBadgeView.swift
// WaterSafe

import SwiftUI

struct RiskBadgeView: View {
    let level: String
    
    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(badgeColor)
                .frame(width: 8, height: 8)
            
            Text(displayText)
                .font(.caption.weight(.medium))
                .foregroundColor(badgeColor)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(
            Capsule()
                .fill(badgeColor.opacity(0.15))
        )
        .accessibilityLabel("Risk level: \(displayText)")
    }
    
    private var displayText: String {
        switch level.lowercased() {
        case "low":
            return "Low Risk"
        case "medium":
            return "Medium Risk"
        case "high":
            return "High Risk"
        default:
            return level.capitalized
        }
    }
    
    private var badgeColor: Color {
        switch level.lowercased() {
        case "low":
            return .riskLow
        case "medium":
            return .riskMedium
        case "high":
            return .riskHigh
        default:
            return .secondaryText
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        RiskBadgeView(level: "low")
        RiskBadgeView(level: "medium")
        RiskBadgeView(level: "high")
    }
    .padding()
}
