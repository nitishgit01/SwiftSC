// EmergencyBannerView.swift
// WaterSafe

import SwiftUI

struct EmergencyBannerView: View {
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Need safe water now?")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text("Tap for the fastest purification method")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding()
            .background(
                LinearGradient(
                    colors: [Color.appOrange, Color.appOrange.opacity(0.85)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(16)
            .shadow(color: Color.appOrange.opacity(0.3), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Emergency: Need safe water now?")
        .accessibilityHint("Double tap to see the fastest purification method")
    }
}

#Preview {
    EmergencyBannerView(onTap: {})
        .padding()
}
