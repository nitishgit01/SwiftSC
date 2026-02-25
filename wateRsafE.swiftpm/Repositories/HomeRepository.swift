// HomeRepository.swift
// WaterSafe

import CoreData
import Foundation

final class HomeRepository: @unchecked Sendable {
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext = PersistenceController.shared.viewContext) {
        self.context = context
    }
    
    // MARK: - Tip of the Day
    
    /// Returns the TipOfTheDay for today using Date.dayIndex % total tips count
    func fetchTodaysTip() -> TipOfTheDay? {
        let request = NSFetchRequest<TipOfTheDay>(entityName: "TipOfTheDay")
        request.sortDescriptors = [NSSortDescriptor(key: "sortOrder", ascending: true)]
        
        do {
            let tips = try context.fetch(request)
            guard !tips.isEmpty else { return nil }
            
            let dayIndex = Date().dayIndex
            let tipIndex = dayIndex % tips.count
            return tips[tipIndex]
        } catch {
            print("HomeRepository: Failed to fetch tips - \(error)")
            return nil
        }
    }
    
    // MARK: - Checklist Progress
    
    /// Returns today's DailyChecklistLog if it exists, nil otherwise
    func fetchTodaysChecklistLog() -> DailyChecklistLog? {
        let today = Date().startOfDay
        
        let request = NSFetchRequest<DailyChecklistLog>(entityName: "DailyChecklistLog")
        request.predicate = NSPredicate(format: "date == %@", today as NSDate)
        request.fetchLimit = 1
        
        do {
            return try context.fetch(request).first
        } catch {
            print("HomeRepository: Failed to fetch today's log - \(error)")
            return nil
        }
    }
    
    /// Returns the count of default checklist items
    func fetchDefaultChecklistItemCount() -> Int {
        let request = NSFetchRequest<DefaultChecklistItem>(entityName: "DefaultChecklistItem")
        
        do {
            return try context.count(for: request)
        } catch {
            print("HomeRepository: Failed to count default items - \(error)")
            return 7 // Fallback to expected count
        }
    }
    
    // MARK: - Emergency Quick Access
    
    /// Returns the PurificationMethod with name "Boiling" for the emergency modal
    func fetchBoilingMethod() -> PurificationMethod? {
        let request = NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
        request.predicate = NSPredicate(format: "name ==[cd] %@", "Boiling")
        request.fetchLimit = 1
        
        do {
            return try context.fetch(request).first
        } catch {
            print("HomeRepository: Failed to fetch boiling method - \(error)")
            return nil
        }
    }
    
    /// Returns a PurificationMethod by name
    func fetchMethod(byName name: String) -> PurificationMethod? {
        let request = NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
        request.predicate = NSPredicate(format: "name ==[cd] %@", name)
        request.fetchLimit = 1
        
        do {
            return try context.fetch(request).first
        } catch {
            print("HomeRepository: Failed to fetch method - \(error)")
            return nil
        }
    }
}
