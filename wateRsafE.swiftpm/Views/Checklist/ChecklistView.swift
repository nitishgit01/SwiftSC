// ChecklistView.swift
// WaterSafe

import SwiftUI

struct ChecklistView: View {
    @StateObject private var viewModel = ChecklistViewModel()
    @Environment(\.editMode) private var editMode
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Date header
                    Text(viewModel.todayDateString)
                        .font(.subheadline)
                        .foregroundColor(.secondaryText)
                    
                    // Progress ring
                    ChecklistProgressRingView(
                        percentage: viewModel.completionPercentage,
                        completedCount: viewModel.completedCount,
                        totalCount: viewModel.totalCount
                    )
                    .frame(height: 160)
                    
                    // Default items
                    VStack(spacing: 12) {
                        ForEach(viewModel.defaultItems, id: \.id) { item in
                            ChecklistItemRowView(
                                text: item.text,
                                isCompleted: viewModel.isItemCompleted(itemId: item.id, isDefault: true),
                                tooltipText: item.tooltipText,
                                onToggle: {
                                    withAnimation(.spring(response: 0.3)) {
                                        viewModel.toggleItem(itemId: item.id, isDefault: true)
                                    }
                                },
                                canDelete: false
                            )
                        }
                    }
                    .padding(.horizontal)
                    
                    // Custom items section
                    if !viewModel.customItems.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeaderView(title: "My Items")
                                .padding(.horizontal)
                            
                            customItemsList
                        }
                    }
                    
                    // Add item button
                    Button(action: {
                        viewModel.showAddItemSheet = true
                    }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.appBlue)
                            
                            Text("Add your own step")
                                .foregroundColor(.appBlue)
                            
                            Spacer()
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.appBlue.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [5]))
                        )
                    }
                    .padding(.horizontal)
                    .accessibilityLabel("Add custom checklist item")
                }
                .padding(.vertical)
            }
            .navigationTitle("Daily Checklist")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if !viewModel.customItems.isEmpty {
                        Button(viewModel.isEditMode ? "Done" : "Edit") {
                            withAnimation {
                                viewModel.isEditMode.toggle()
                            }
                        }
                    }
                }
            }
            .sheet(isPresented: $viewModel.showAddItemSheet) {
                AddCustomItemSheet(viewModel: viewModel)
            }
            .onAppear {
                viewModel.loadData()
            }
        }
    }
    
    @ViewBuilder
    private var customItemsList: some View {
        VStack(spacing: 12) {
            ForEach(viewModel.customItems, id: \.id) { item in
                ChecklistItemRowView(
                    text: item.text,
                    isCompleted: viewModel.isItemCompleted(itemId: item.id, isDefault: false),
                    tooltipText: nil,
                    onToggle: {
                        withAnimation(.spring(response: 0.3)) {
                            viewModel.toggleItem(itemId: item.id, isDefault: false)
                        }
                    },
                    canDelete: viewModel.isEditMode,
                    onDelete: {
                        viewModel.removeCustomItem(id: item.id)
                    }
                )
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    ChecklistView()
        .environment(\.managedObjectContext, PersistenceController.shared.viewContext)
}
