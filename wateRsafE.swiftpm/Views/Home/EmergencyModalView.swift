// EmergencyModalView.swift
// WaterSafe

import SwiftUI

struct EmergencyModalView: View {
    let boilingMethod: PurificationMethod?
    let onSeeAllMethods: () -> Void
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "flame.fill")
                                .font(.title)
                                .foregroundColor(.appOrange)
                            
                            Text("Fastest Way to Purify Water")
                                .font(.title2.bold())
                                .foregroundColor(.primaryText)
                        }
                        
                        Text("Boiling is the most reliable method when you have heat.")
                            .font(.body)
                            .foregroundColor(.secondaryText)
                    }
                    
                    Divider()
                    
                    // Steps
                    if let method = boilingMethod {
                        VStack(alignment: .leading, spacing: 16) {
                            ForEach(method.steps) { step in
                                EmergencyStepRow(
                                    stepNumber: step.stepNumber,
                                    text: step.text
                                )
                            }
                        }
                    } else {
                        // Fallback steps if method not found
                        VStack(alignment: .leading, spacing: 16) {
                            EmergencyStepRow(stepNumber: 1, text: "Fill a clean pot with water from your source.")
                            EmergencyStepRow(stepNumber: 2, text: "Place on heat and bring to a rolling boil.")
                            EmergencyStepRow(stepNumber: 3, text: "Boil for 1 minute (3 minutes above 2,000m altitude).")
                            EmergencyStepRow(stepNumber: 4, text: "Remove from heat and cover. Let cool naturally.")
                            EmergencyStepRow(stepNumber: 5, text: "Pour into a clean, covered container.")
                        }
                    }
                    
                    // Warning
                    warningCard
                    
                    // See All Methods button
                    Button(action: onSeeAllMethods) {
                        HStack {
                            Text("See All Purification Methods")
                                .fontWeight(.medium)
                            
                            Image(systemName: "arrow.right")
                        }
                        .foregroundColor(.appBlue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.appBlue, lineWidth: 2)
                        )
                    }
                    .accessibilityHint("Opens the full list of purification methods")
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondaryText)
                            .font(.title3)
                    }
                    .accessibilityLabel("Close")
                }
            }
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
    }
    
    @ViewBuilder
    private var warningCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(.appOrange)
                .font(.title3)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Important")
                    .font(.headline)
                    .foregroundColor(.primaryText)
                
                Text("Boiling does not remove chemicals. If water smells of fuel or chemicals, do not use it.")
                    .font(.body)
                    .foregroundColor(.secondaryText)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.appOrange.opacity(0.1))
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Warning: Boiling does not remove chemicals. If water smells of fuel or chemicals, do not use it.")
    }
}

struct EmergencyStepRow: View {
    let stepNumber: Int
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.appOrange)
                    .frame(width: 28, height: 28)
                
                Text("\(stepNumber)")
                    .font(.subheadline.bold())
                    .foregroundColor(.white)
            }
            
            Text(text)
                .font(.body)
                .foregroundColor(.primaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Step \(stepNumber): \(text)")
    }
}

#Preview {
    EmergencyModalView(
        boilingMethod: nil,
        onSeeAllMethods: {}
    )
}
