// ChecklistProgressCardView.swift
// WaterSafe

import SwiftUI

struct ChecklistProgressCardView: View {
    let completedCount: Int
    let totalCount: Int
    let percentage: Double
    let onViewChecklist: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Today's Checklist")
                        .font(.headline)
                        .foregroundColor(.primaryText)
                    
                    Text(Date().formattedDayString)
                        .font(.caption)
                        .foregroundColor(.secondaryText)
                }
                
                Spacer()
                
                // Mini progress ring
                miniProgressRing
            }
            
            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.appBlue.opacity(0.15))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.appBlue)
                        .frame(width: geometry.size.width * min(percentage / 100, 1.0), height: 8)
                        .animation(.spring(response: 0.4), value: percentage)
                }
            }
            .frame(height: 8)
            
            HStack {
                Text("\(completedCount) of \(totalCount) completed")
                    .font(.subheadline)
                    .foregroundColor(.secondaryText)
                
                Spacer()
                
                Button(action: onViewChecklist) {
                    HStack(spacing: 4) {
                        Text("View Checklist")
                            .font(.subheadline.weight(.medium))
                        
                        Image(systemName: "arrow.right")
                            .font(.caption)
                    }
                    .foregroundColor(.appBlue)
                }
                .accessibilityLabel("View full checklist")
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Today's checklist progress: \(completedCount) of \(totalCount) completed, \(Int(percentage)) percent")
    }
    
    @ViewBuilder
    private var miniProgressRing: some View {
        ZStack {
            Circle()
                .stroke(Color.appBlue.opacity(0.15), lineWidth: 4)
                .frame(width: 44, height: 44)
            
            Circle()
                .trim(from: 0, to: min(percentage / 100, 1.0))
                .stroke(Color.appBlue, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .frame(width: 44, height: 44)
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: 0.4), value: percentage)
            
            Text("\(Int(percentage))%")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.primaryText)
        }
        .accessibilityHidden(true)
    }
}

#Preview {
    VStack(spacing: 16) {
        ChecklistProgressCardView(
            completedCount: 0,
            totalCount: 7,
            percentage: 0,
            onViewChecklist: {}
        )
        
        ChecklistProgressCardView(
            completedCount: 4,
            totalCount: 7,
            percentage: 57,
            onViewChecklist: {}
        )
        
        ChecklistProgressCardView(
            completedCount: 7,
            totalCount: 7,
            percentage: 100,
            onViewChecklist: {}
        )
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
