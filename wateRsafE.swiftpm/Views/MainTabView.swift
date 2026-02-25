// MainTabView.swift
// WaterSafe

import SwiftUI

enum AppTab: String, Hashable {
    case home
    case purify
    case checklist
    case identify
    case build
    case track
}

struct MainTabView: View {
    
    @State private var selectedTab: AppTab = .home
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            HomeView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(AppTab.home)
            
            PurifyView()
                .tabItem {
                    Label("Purify", systemImage: "drop.fill")
                }
                .tag(AppTab.purify)
            
            ChecklistView()
                .tabItem {
                    Label("Checklist", systemImage: "checkmark.circle.fill")
                }
                .tag(AppTab.checklist)
            
            PlaceholderTabView(
                title: "Identify",
                subtitle: "Contamination signs and disease prevention guides",
                systemImage: "magnifyingglass.circle.fill"
            )
            .tabItem {
                Label("Identify", systemImage: "magnifyingglass")
            }
            .tag(AppTab.identify)
            
            PlaceholderTabView(
                title: "Build",
                subtitle: "DIY water filter construction guides with video",
                systemImage: "wrench.and.screwdriver.fill"
            )
            .tabItem {
                Label("Build", systemImage: "wrench.and.screwdriver")
            }
            .tag(AppTab.build)
        }
        .tint(.appBlue)
    }
}

#Preview {
    MainTabView()
        .environment(\.managedObjectContext, PersistenceController.shared.viewContext)
}
