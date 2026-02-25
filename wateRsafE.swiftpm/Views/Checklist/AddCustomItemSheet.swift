// AddCustomItemSheet.swift
// WaterSafe

import SwiftUI

struct AddCustomItemSheet: View {
    @ObservedObject var viewModel: ChecklistViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Text field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Describe the step...")
                        .font(.subheadline)
                        .foregroundColor(.secondaryText)
                    
                    TextField("e.g., Check filter for damage", text: $viewModel.newItemText)
                        .textFieldStyle(.plain)
                        .font(.body)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color(.systemGray6))
                        )
                        .focused($isTextFieldFocused)
                        .onSubmit {
                            if viewModel.canAddItem {
                                viewModel.addCustomItem()
                            }
                        }
                    
                    // Character counter
                    HStack {
                        Spacer()
                        Text("\(viewModel.characterCount)/80")
                            .font(.caption)
                            .foregroundColor(viewModel.characterCount > 80 ? .riskHigh : .tertiaryText)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Add button
                Button(action: {
                    viewModel.addCustomItem()
                }) {
                    Text("Add Item")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(viewModel.canAddItem ? Color.appBlue : Color.appBlue.opacity(0.4))
                        .cornerRadius(12)
                }
                .disabled(!viewModel.canAddItem)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .padding(.top)
            .navigationTitle("Add Checklist Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        viewModel.newItemText = ""
                        dismiss()
                    }
                }
            }
            .onAppear {
                isTextFieldFocused = true
            }
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    AddCustomItemSheet(viewModel: ChecklistViewModel())
}
