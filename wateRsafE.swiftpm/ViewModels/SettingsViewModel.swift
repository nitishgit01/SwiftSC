// SettingsViewModel.swift
// WaterSafe

import Foundation
import SwiftUI
import CoreData

@MainActor
final class SettingsViewModel: ObservableObject {
    
    @Published var showResetConfirmation: Bool = false
    @Published var resetCompleted: Bool = false
    
    private let purificationRepository: PurificationRepository
    private let checklistRepository: ChecklistRepository
    
    init(
        purificationRepository: PurificationRepository = PurificationRepository(),
        checklistRepository: ChecklistRepository = ChecklistRepository()
    ) {
        self.purificationRepository = purificationRepository
        self.checklistRepository = checklistRepository
    }
    
    // MARK: - App Info
    
    var appVersion: String {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "Version \(version) (\(build))"
    }
    
    var appName: String {
        "WaterSafe"
    }
    
    // MARK: - Reset Data
    
    /// Resets all user-generated data while preserving seed data
    func resetUserData() {
        // Clear favorites
        purificationRepository.clearAllFavorites()
        
        // Clear checklist data
        checklistRepository.clearAllUserData()
        
        // Clear water quality logs (future data)
        clearWaterQualityLogs()
        
        // Clear user water sources (future data)
        clearUserWaterSources()
        
        resetCompleted = true
        
        // Reset the flag after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.resetCompleted = false
        }
    }
    
    private func clearWaterQualityLogs() {
        let context = PersistenceController.shared.viewContext
        let request: NSFetchRequest<WaterQualityLog> = WaterQualityLog.fetchRequest()
        
        do {
            let logs = try context.fetch(request)
            for log in logs {
                context.delete(log)
            }
            PersistenceController.shared.save(context: context)
        } catch {
            print("SettingsViewModel: Failed to clear water quality logs - \(error)")
        }
    }
    
    private func clearUserWaterSources() {
        let context = PersistenceController.shared.viewContext
        let request: NSFetchRequest<UserWaterSource> = UserWaterSource.fetchRequest()
        
        do {
            let sources = try context.fetch(request)
            for source in sources {
                context.delete(source)
            }
            PersistenceController.shared.save(context: context)
        } catch {
            print("SettingsViewModel: Failed to clear user water sources - \(error)")
        }
    }
}
