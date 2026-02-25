// WaterSafeApp.swift
// WaterSafe

import SwiftUI

@main
struct WaterSafeApp: App {
    
    private let persistence = PersistenceController.shared
    
    init() {
        // Seed Core Data on first launch from bundled JSON
        let seeder = SeedDataLoader(
            context: PersistenceController.shared.newBackgroundContext()
        )
        seeder.seedIfNeeded()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.managedObjectContext, persistence.viewContext)
        }
    }
}

// RootView determines whether to show onboarding or main app
struct RootView: View {
    @AppStorage(UserDefaultsKeys.hasCompletedOnboarding)
    private var hasCompletedOnboarding = false
    
    var body: some View {
        if hasCompletedOnboarding {
            MainTabView()
        } else {
            OnboardingContainerView()
        }
    }
}
