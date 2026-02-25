// QuickAccessRowView.swift
// WaterSafe

import SwiftUI

struct QuickAccessRowView: View {
    @Binding var selectedTab: AppTab
    @State private var showingComingSoon = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Access")
                .font(.headline)
                .foregroundColor(.primaryText)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    // Boiling
                    QuickAccessButton(
                        icon: "flame.fill",
                        title: "Boiling",
                        color: .appOrange
                    ) {
                        selectedTab = .purify
                    }
                    
                    // Chemical
                    QuickAccessButton(
                        icon: "pills.fill",
                        title: "Chemical",
                        color: .appBlue
                    ) {
                        selectedTab = .purify
                    }
                    
                    // Handwashing
                    QuickAccessButton(
                        icon: "hands.sparkles.fill",
                        title: "Handwashing",
                        color: .riskLow
                    ) {
                        showingComingSoon = true
                    }
                    
                    // Log Water
                    QuickAccessButton(
                        icon: "square.and.pencil",
                        title: "Log Water",
                        color: .riskMedium
                    ) {
                        showingComingSoon = true
                    }
                }
                .padding(.horizontal)
            }
        }
        .alert("Coming Soon", isPresented: $showingComingSoon) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This feature will be available in a future update.")
        }
    }
}

struct QuickAccessButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(color.opacity(0.15))
                        .frame(width: 56, height: 56)
                    
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(color)
                }
                
                Text(title)
                    .font(.caption)
                    .foregroundColor(.primaryText)
            }
            .frame(width: 80)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint("Double tap to access \(title)")
    }
}

#Preview {
    QuickAccessRowView(selectedTab: .constant(.home))
}
