// PlaceholderTabView.swift
// WaterSafe

import SwiftUI

struct PlaceholderTabView: View {
    let title: String
    let subtitle: String
    let systemImage: String
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                
                Image(systemName: systemImage)
                    .font(.system(size: 60))
                    .foregroundColor(.appBlue.opacity(0.4))
                    .accessibilityHidden(true)
                
                Text(title)
                    .font(.title2.bold())
                    .foregroundColor(.primaryText)
                
                Text(subtitle)
                    .font(.body)
                    .foregroundColor(.secondaryText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                
                Text("Coming in next update")
                    .font(.caption)
                    .foregroundColor(.tertiaryText)
                    .padding(.top, 4)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.appBackground)
            .navigationTitle(title)
        }
        .accessibilityLabel("\(title) feature")
        .accessibilityHint("This feature is coming in a future update")
    }
}

#Preview {
    PlaceholderTabView(
        title: "Build",
        subtitle: "DIY water filter construction guides with video",
        systemImage: "wrench.and.screwdriver.fill"
    )
}
