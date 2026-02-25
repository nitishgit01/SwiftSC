// EffectivenessBadgeView.swift
// WaterSafe

import SwiftUI

struct EffectivenessBadgeView: View {
    let level: String
    
    var body: some View {
        Text(displayText)
            .font(.caption.weight(.medium))
            .foregroundColor(badgeColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(badgeColor.opacity(0.15))
            )
            .accessibilityLabel("Effectiveness: \(displayText)")
    }
    
    private var displayText: String {
        switch level.lowercased() {
        case "high":
            return "High Effectiveness"
        case "medium":
            return "Medium Effectiveness"
        case "low":
            return "Low Effectiveness"
        default:
            return level.capitalized
        }
    }
    
    private var badgeColor: Color {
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

#Preview {
    VStack(spacing: 12) {
        EffectivenessBadgeView(level: "high")
        EffectivenessBadgeView(level: "medium")
        EffectivenessBadgeView(level: "low")
    }
    .padding()
}
