// SettingsView.swift
// WaterSafe

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = SettingsViewModel()
    @State private var showingResetConfirmation = false
    @State private var showingResetSuccess = false
    
    var body: some View {
        NavigationStack {
            List {
                // About Section
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("WaterSafe")
                            .font(.title2.weight(.bold))
                            .foregroundColor(.appBlue)
                        
                        Text("Version 1.0")
                            .font(.subheadline)
                            .foregroundColor(.secondaryText)
                    }
                    .padding(.vertical, 8)
                    .listRowBackground(Color.clear)
                } header: {
                    Text("About")
                }
                
                // App Info Section
                Section {
                    InfoRow(label: "Built for", value: "Swift Student Challenge 2025")
                    InfoRow(label: "Platform", value: "iOS 17+")
                    InfoRow(label: "Made with", value: "SwiftUI & Core Data")
                    InfoRow(label: "Network", value: "Works 100% Offline")
                } header: {
                    Text("App Information")
                }
                
                // Language Section
                Section {
                    HStack {
                        Label("Language", systemImage: "globe")
                            .foregroundColor(.primaryText)
                        
                        Spacer()
                        
                        Text("English")
                            .foregroundColor(.secondaryText)
                    }
                } header: {
                    Text("Language")
                } footer: {
                    Text("Additional languages coming in future updates.")
                }
                
                // Purpose Section
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Our Mission")
                            .font(.headline)
                            .foregroundColor(.appBlue)
                        
                        Text("WaterSafe was created to provide life-saving water purification guidance to people in crisis situations, remote areas, or anywhere clean water access is uncertain.")
                            .font(.body)
                            .foregroundColor(.secondaryText)
                        
                        Text("All content is sourced from WHO, CDC, and EPA guidelines to ensure accuracy and safety.")
                            .font(.body)
                            .foregroundColor(.secondaryText)
                    }
                    .padding(.vertical, 8)
                } header: {
                    Text("Purpose")
                }
                
                // Data Management Section
                Section {
                    Button(action: { showingResetConfirmation = true }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.red)
                            
                            Text("Reset App Data")
                                .foregroundColor(.red)
                            
                            Spacer()
                        }
                    }
                    .accessibilityLabel("Reset app data")
                    .accessibilityHint("Double tap to reset all app data including favorites and checklists")
                } header: {
                    Text("Data Management")
                } footer: {
                    Text("This will clear all favorites, custom checklist items, and reset the app to its initial state. Seed data will be restored.")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .confirmationDialog(
                "Reset App Data?",
                isPresented: $showingResetConfirmation,
                titleVisibility: .visible
            ) {
                Button("Reset All Data", role: .destructive) {
                    viewModel.resetUserData()
                    showingResetSuccess = true
                }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("This will delete all your favorites, custom checklist items, and logs. This action cannot be undone.")
            }
            .alert("Data Reset Complete", isPresented: $showingResetSuccess) {
                Button("OK") {
                    dismiss()
                }
            } message: {
                Text("The app has been reset to its initial state.")
            }
        }
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.primaryText)
            
            Spacer()
            
            Text(value)
                .foregroundColor(.secondaryText)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(label): \(value)")
    }
}

#Preview {
    SettingsView()
}
