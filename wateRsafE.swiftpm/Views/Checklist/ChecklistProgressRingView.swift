// ChecklistProgressRingView.swift
// WaterSafe

import SwiftUI

struct ChecklistProgressRingView: View {
    let percentage: Double
    let completedCount: Int
    let totalCount: Int
    
    private let lineWidth: CGFloat = 12
    
    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(Color.appBlue.opacity(0.15), lineWidth: lineWidth)
            
            // Progress ring
            Circle()
                .trim(from: 0, to: min(percentage / 100, 1.0))
                .stroke(
                    progressGradient,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: 0.6, dampingFraction: 0.8), value: percentage)
            
            // Center content
            VStack(spacing: 4) {
                Text("\(Int(percentage))%")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.primaryText)
                    .contentTransition(.numericText())
                    .animation(.easeInOut, value: percentage)
                
                Text("\(completedCount) of \(totalCount)")
                    .font(.subheadline)
                    .foregroundColor(.secondaryText)
            }
        }
        .padding()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Checklist progress: \(Int(percentage)) percent complete. \(completedCount) of \(totalCount) items completed.")
    }
    
    private var progressGradient: AngularGradient {
        AngularGradient(
            gradient: Gradient(colors: [.appBlue, .riskLow]),
            center: .center,
            startAngle: .degrees(0),
            endAngle: .degrees(360 * percentage / 100)
        )
    }
}

#Preview {
    VStack(spacing: 32) {
        ChecklistProgressRingView(
            percentage: 0,
            completedCount: 0,
            totalCount: 7
        )
        .frame(height: 160)
        
        ChecklistProgressRingView(
            percentage: 57,
            completedCount: 4,
            totalCount: 7
        )
        .frame(height: 160)
        
        ChecklistProgressRingView(
            percentage: 100,
            completedCount: 7,
            totalCount: 7
        )
        .frame(height: 160)
    }
    .padding()
}
