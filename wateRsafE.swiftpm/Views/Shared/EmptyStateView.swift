// EmptyStateView.swift
// WaterSafe

import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundColor(.appBlue.opacity(0.4))
                .accessibilityHidden(true)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.primaryText)
            
            Text(message)
                .font(.body)
                .foregroundColor(.secondaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .fontWeight(.medium)
                        .foregroundColor(.appBlue)
                }
                .padding(.top, 8)
            }
        }
        .padding()
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title). \(message)")
    }
}

#Preview {
    VStack(spacing: 40) {
        EmptyStateView(
            icon: "heart",
            title: "No Favorites Yet",
            message: "Tap the heart icon on any purification method to add it to your favorites."
        )
        
        EmptyStateView(
            icon: "magnifyingglass",
            title: "No Results",
            message: "Try a different search term.",
            actionTitle: "Clear Search",
            action: {}
        )
    }
}
