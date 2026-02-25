// SectionHeaderView.swift
// WaterSafe

import SwiftUI

struct SectionHeaderView: View {
    let title: String
    var subtitle: String? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primaryText)
            
            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondaryText)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        SectionHeaderView(title: "No Resources Needed")
        SectionHeaderView(title: "Basic Resources", subtitle: "Requires some materials")
    }
    .padding()
}
