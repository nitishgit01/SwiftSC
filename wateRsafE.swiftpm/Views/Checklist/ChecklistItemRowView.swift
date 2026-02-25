// ChecklistItemRowView.swift
// WaterSafe

import SwiftUI

struct ChecklistItemRowView: View {
    let text: String
    let isCompleted: Bool
    var tooltipText: String? = nil
    let onToggle: () -> Void
    var canDelete: Bool = false
    var onDelete: (() -> Void)? = nil
    
    @State private var showingTooltip = false
    
    var body: some View {
        HStack(spacing: 12) {
            // Delete button (edit mode)
            if canDelete {
                Button(action: {
                    onDelete?()
                }) {
                    Image(systemName: "minus.circle.fill")
                        .foregroundColor(.riskHigh)
                        .font(.title3)
                }
                .accessibilityLabel("Delete item")
                .transition(.move(edge: .leading).combined(with: .opacity))
            }
            
            // Checkbox
            Button(action: onToggle) {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(isCompleted ? .riskLow : .tertiaryText)
                    .scaleEffect(isCompleted ? 1.0 : 0.95)
            }
            .accessibilityLabel(isCompleted ? "Completed" : "Not completed")
            .accessibilityHint("Double tap to toggle")
            
            // Text
            Text(text)
                .font(.body)
                .foregroundColor(isCompleted ? .secondaryText : .primaryText)
                .strikethrough(isCompleted, color: .secondaryText)
                .animation(.easeInOut(duration: 0.2), value: isCompleted)
            
            Spacer()
            
            // Info button (for default items with tooltip)
            if let tooltip = tooltipText {
                Button(action: {
                    showingTooltip = true
                }) {
                    Image(systemName: "info.circle")
                        .foregroundColor(.appBlue)
                }
                .accessibilityLabel("More information")
                .popover(isPresented: $showingTooltip) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tip")
                            .font(.headline)
                            .foregroundColor(.primaryText)
                        
                        Text(tooltip)
                            .font(.body)
                            .foregroundColor(.secondaryText)
                    }
                    .padding()
                    .frame(maxWidth: 300)
                    .presentationCompactAdaptation(.popover)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isCompleted ? Color.riskLow.opacity(0.08) : Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture {
            onToggle()
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(text). \(isCompleted ? "Completed" : "Not completed")")
        .accessibilityHint("Double tap to toggle completion")
    }
}

#Preview {
    VStack(spacing: 12) {
        ChecklistItemRowView(
            text: "Collect water from the safest available source",
            isCompleted: false,
            tooltipText: "Wells and springs are generally safer than rivers and ponds.",
            onToggle: {}
        )
        
        ChecklistItemRowView(
            text: "Purify water using your available method",
            isCompleted: true,
            tooltipText: "Boiling is the most reliable method when fuel is available.",
            onToggle: {}
        )
        
        ChecklistItemRowView(
            text: "Custom item without tooltip",
            isCompleted: false,
            onToggle: {},
            canDelete: true,
            onDelete: {}
        )
    }
    .padding()
}
