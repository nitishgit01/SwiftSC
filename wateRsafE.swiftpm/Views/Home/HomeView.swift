// HomeView.swift
// WaterSafe

import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: AppTab
    @StateObject private var viewModel = HomeViewModel()
    @State private var showSettings = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Emergency Banner
                    EmergencyBannerView(onTap: {
                        viewModel.showEmergencyModal = true
                    })
                    .padding(.horizontal)
                    
                    // Checklist Progress Card
                    ChecklistProgressCardView(
                        completedCount: viewModel.completedCount,
                        totalCount: viewModel.totalCount,
                        percentage: viewModel.completionPercentage,
                        onViewChecklist: {
                            selectedTab = .checklist
                        }
                    )
                    .padding(.horizontal)
                    
                    // Quick Access Row
                    QuickAccessRowView(selectedTab: $selectedTab)
                    
                    // Tip of the Day
                    if let tip = viewModel.todaysTip {
                        TipCardView(tip: tip)
                            .padding(.horizontal)
                    }
                    
                    Spacer(minLength: 20)
                }
                .padding(.top)
            }
            .navigationTitle("WaterSafe")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showSettings = true
                    }) {
                        Image(systemName: "gearshape.fill")
                            .foregroundColor(.appBlue)
                    }
                    .accessibilityLabel("Settings")
                }
            }
            .sheet(isPresented: $viewModel.showEmergencyModal) {
                EmergencyModalView(
                    boilingMethod: viewModel.boilingMethod,
                    onSeeAllMethods: {
                        viewModel.showEmergencyModal = false
                        selectedTab = .purify
                    }
                )
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
            .onAppear {
                viewModel.loadData()
            }
        }
    }
}

#Preview {
    HomeView(selectedTab: .constant(.home))
        .environment(\.managedObjectContext, PersistenceController.shared.viewContext)
}
