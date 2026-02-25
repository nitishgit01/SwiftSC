// MethodStepView.swift
// WaterSafe

import SwiftUI

struct MethodStepView: View {
    let step: Step
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            // Step number
            ZStack {
                Circle()
                    .fill(Color.appBlue)
                    .frame(width: 32, height: 32)
                
                Text("\(step.stepNumber)")
                    .font(.headline)
                    .foregroundColor(.white)
            }
            .accessibilityHidden(true)
            
            // Step content
            VStack(alignment: .leading, spacing: 8) {
                Text(step.text)
                    .font(.body)
                    .foregroundColor(.primaryText)
                    .fixedSize(horizontal: false, vertical: true)
                
                // Placeholder for illustration
                if let assetName = step.illustrationAsset, !assetName.isEmpty {
                    illustrationPlaceholder
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Step \(step.stepNumber): \(step.text)")
    }
    
    @ViewBuilder
    private var illustrationPlaceholder: some View {
        HStack {
            Image(systemName: "photo")
                .foregroundColor(.tertiaryText)
            Text("Illustration")
                .font(.caption)
                .foregroundColor(.tertiaryText)
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.tertiaryText.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [5]))
        )
        .accessibilityHidden(true)
    }
}

#Preview {
    VStack(spacing: 12) {
        MethodStepView(step: Step(stepNumber: 1, text: "Fill a clean pot or container with water from your source.", illustrationAsset: "step_boil_1"))
        
        MethodStepView(step: Step(stepNumber: 2, text: "Place on heat source and bring to a full, rolling boil.", illustrationAsset: nil))
    }
    .padding()
}
