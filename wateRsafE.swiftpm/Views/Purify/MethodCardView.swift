// MethodCardView.swift
// WaterSafe

import SwiftUI

struct MethodCardView: View {
    let method: PurificationMethod
    let isFavorite: Bool
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Method icon
            methodIcon
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                Text(method.name)
                    .font(.headline)
                    .foregroundColor(.primaryText)
                
                Text(method.summary)
                    .font(.subheadline)
                    .foregroundColor(.secondaryText)
                    .lineLimit(2)
                
                EffectivenessBadgeView(level: method.effectivenessLevel)
            }
            
            Spacer()
            
            // Favorite button
            VStack {
                Button(action: onFavoriteToggle) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.title3)
                        .foregroundColor(isFavorite ? .red : .secondaryText)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isFavorite ? "Remove from favorites" : "Add to favorites")
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.tertiaryText)
            }
            .padding(.vertical, 4)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.08), radius: 4, y: 2)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(method.name). \(method.summary). Effectiveness: \(method.effectivenessLevel)")
        .accessibilityHint("Double tap to view details")
    }
    
    @ViewBuilder
    private var methodIcon: some View {
        let iconName = iconForMethod(method.name)
        
        ZStack {
            Circle()
                .fill(Color.appBlue.opacity(0.1))
                .frame(width: 50, height: 50)
            
            Image(systemName: iconName)
                .font(.title2)
                .foregroundColor(.appBlue)
        }
        .accessibilityHidden(true)
    }
    
    private func iconForMethod(_ name: String) -> String {
        switch name.lowercased() {
        case let n where n.contains("boil"):
            return "flame.fill"
        case let n where n.contains("solar"):
            return "sun.max.fill"
        case let n where n.contains("chlorine"):
            return "pills.fill"
        case let n where n.contains("iodine"):
            return "drop.fill"
        case let n where n.contains("cloth"):
            return "rectangle.split.3x1.fill"
        case let n where n.contains("ceramic"):
            return "cylinder.fill"
        default:
            return "drop.fill"
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        // Preview with mock data
        MethodCardView(
            method: PreviewMocks.boilingMethod,
            isFavorite: false,
            onFavoriteToggle: {}
        )
        
        MethodCardView(
            method: PreviewMocks.boilingMethod,
            isFavorite: true,
            onFavoriteToggle: {}
        )
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

// MARK: - Preview Mocks

enum PreviewMocks {
    static var boilingMethod: PurificationMethod {
        let context = PersistenceController.shared.viewContext
        let method = PurificationMethod(context: context)
        method.id = UUID()
        method.name = "Boiling"
        method.summary = "Kills all bacteria and viruses. Needs fire and a pot."
        method.effectivenessLevel = "high"
        method.resourceTier = "none"
        method.materialsJSON = "[]"
        method.stepsJSON = "[]"
        method.removesPathogensJSON = "{}"
        method.limitationsText = ""
        method.illustrationAsset = ""
        method.sortOrder = 1
        return method
    }
}
