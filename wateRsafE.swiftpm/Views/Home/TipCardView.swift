// TipCardView.swift
// WaterSafe

import SwiftUI

struct TipCardView: View {
    let tip: TipOfTheDay
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: tip.iconName)
                    .font(.title2)
                    .foregroundColor(.appBlue)
                
                Text("Tip of the Day")
                    .font(.caption.weight(.medium))
                    .foregroundColor(.appBlue)
                    .textCase(.uppercase)
                
                Spacer()
            }
            
            Text(tip.title)
                .font(.headline)
                .foregroundColor(.primaryText)
            
            Text(tip.body)
                .font(.body)
                .foregroundColor(.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.appBlue.opacity(0.2), lineWidth: 1)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Tip of the day: \(tip.title). \(tip.body)")
    }
}

#Preview {
    VStack {
        TipCardView(tip: PreviewTipMock.sampleTip)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

enum PreviewTipMock {
    static var sampleTip: TipOfTheDay {
        let context = PersistenceController.shared.viewContext
        let tip = TipOfTheDay(context: context)
        tip.id = UUID()
        tip.title = "Cover your stored water"
        tip.body = "An open container invites insects, dust, and hand contact — all of which recontaminate purified water. Always keep your storage container covered."
        tip.iconName = "drop.fill"
        tip.sortOrder = 1
        return tip
    }
}
