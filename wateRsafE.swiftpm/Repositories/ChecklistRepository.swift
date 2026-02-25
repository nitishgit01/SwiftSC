// ChecklistRepository.swift
// WaterSafe

import CoreData
import Foundation

final class ChecklistRepository: @unchecked Sendable {
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext = PersistenceController.shared.viewContext) {
        self.context = context
    }
    
    // MARK: - Fetch Default Items
    
    /// Returns all DefaultChecklistItems sorted by sortOrder
    func fetchDefaultItems() -> [DefaultChecklistItem] {
        let request = NSFetchRequest<DefaultChecklistItem>(entityName: "DefaultChecklistItem")
        request.sortDescriptors = [NSSortDescriptor(key: "sortOrder", ascending: true)]
        
        do {
            return try context.fetch(request)
        } catch {
            print("ChecklistRepository: Failed to fetch default items - \(error)")
            return []
        }
    }
    
    // MARK: - Fetch Custom Items
    
    /// Returns all active UserChecklistItems sorted by sortOrder
    func fetchCustomItems() -> [UserChecklistItem] {
        let request = NSFetchRequest<UserChecklistItem>(entityName: "UserChecklistItem")
        request.predicate = NSPredicate(format: "isActive == YES")
        request.sortDescriptors = [NSSortDescriptor(key: "sortOrder", ascending: true)]
        
        do {
            return try context.fetch(request)
        } catch {
            print("ChecklistRepository: Failed to fetch custom items - \(error)")
            return []
        }
    }
    
    // MARK: - Daily Log Management
    
    /// Fetches or creates a DailyChecklistLog for today (date normalized to midnight)
    func fetchOrCreateTodayLog() -> DailyChecklistLog {
        let today = Date().startOfDay
        
        let request = NSFetchRequest<DailyChecklistLog>(entityName: "DailyChecklistLog")
        request.predicate = NSPredicate(format: "date == %@", today as NSDate)
        request.fetchLimit = 1
        
        do {
            if let existingLog = try context.fetch(request).first {
                return existingLog
            }
        } catch {
            print("ChecklistRepository: Failed to fetch today's log - \(error)")
        }
        
        // Create new log for today
        let defaultItems = fetchDefaultItems()
        let customItems = fetchCustomItems()
        let totalCount = defaultItems.count + customItems.count
        
        let newLog = DailyChecklistLog(context: context)
        newLog.id = UUID()
        newLog.date = today
        newLog.completedDefaultItemIds = "[]"
        newLog.completedCustomItemIds = "[]"
        newLog.totalItemCount = Int16(totalCount)
        newLog.completedItemCount = 0
        newLog.completionPercentage = 0
        
        PersistenceController.shared.save(context: context)
        return newLog
    }
    
    // MARK: - Toggle Item Completion
    
    /// Adds or removes itemId from the appropriate completed array in today's log
    func toggleItem(itemId: UUID, isDefault: Bool) {
        let log = fetchOrCreateTodayLog()
        
        if isDefault {
            var ids = log.completedDefaultIds
            if ids.contains(itemId) {
                ids.removeAll { $0 == itemId }
            } else {
                ids.append(itemId)
            }
            log.completedDefaultIds = ids
        } else {
            var ids = log.completedCustomIds
            if ids.contains(itemId) {
                ids.removeAll { $0 == itemId }
            } else {
                ids.append(itemId)
            }
            log.completedCustomIds = ids
        }
        
        recalculateCompletion(for: log)
        PersistenceController.shared.save(context: context)
    }
    
    /// Returns whether the given itemId is in today's completed list
    func isItemCompleted(itemId: UUID, isDefault: Bool) -> Bool {
        let log = fetchOrCreateTodayLog()
        
        if isDefault {
            return log.completedDefaultIds.contains(itemId)
        } else {
            return log.completedCustomIds.contains(itemId)
        }
    }
    
    // MARK: - Custom Items Management
    
    /// Creates a new UserChecklistItem with the given text
    func addCustomItem(text: String) {
        let customItems = fetchCustomItems()
        let maxSortOrder = customItems.map { $0.sortOrder }.max() ?? 0
        
        let item = UserChecklistItem(context: context)
        item.id = UUID()
        item.text = text
        item.sortOrder = maxSortOrder + 1
        item.dateAdded = Date()
        item.isActive = true
        
        // Update today's log total count
        let log = fetchOrCreateTodayLog()
        log.totalItemCount += 1
        recalculateCompletion(for: log)
        
        PersistenceController.shared.save(context: context)
    }
    
    /// Sets isActive = false on the given UserChecklistItem (soft delete)
    func removeCustomItem(id: UUID) {
        let request = NSFetchRequest<UserChecklistItem>(entityName: "UserChecklistItem")
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        request.fetchLimit = 1
        
        do {
            if let item = try context.fetch(request).first {
                item.isActive = false
                
                // Remove from today's completed if present and update counts
                let log = fetchOrCreateTodayLog()
                var customIds = log.completedCustomIds
                customIds.removeAll { $0 == id }
                log.completedCustomIds = customIds
                log.totalItemCount = max(0, log.totalItemCount - 1)
                recalculateCompletion(for: log)
                
                PersistenceController.shared.save(context: context)
            }
        } catch {
            print("ChecklistRepository: Failed to remove custom item - \(error)")
        }
    }
    
    /// Updates sortOrder values after user reordering
    func reorderCustomItems(ids: [UUID]) {
        for (index, id) in ids.enumerated() {
            let request = NSFetchRequest<UserChecklistItem>(entityName: "UserChecklistItem")
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            request.fetchLimit = 1
            
            do {
                if let item = try context.fetch(request).first {
                    item.sortOrder = Int16(index)
                }
            } catch {
                print("ChecklistRepository: Failed to reorder item - \(error)")
            }
        }
        
        PersistenceController.shared.save(context: context)
    }
    
    // MARK: - History
    
    /// Returns DailyChecklistLog entries for the last N days, sorted by date ascending
    func fetchRecentLogs(days: Int) -> [DailyChecklistLog] {
        let startDate = Calendar.current.date(byAdding: .day, value: -days, to: Date())?.startOfDay ?? Date()
        
        let request = NSFetchRequest<DailyChecklistLog>(entityName: "DailyChecklistLog")
        request.predicate = NSPredicate(format: "date >= %@", startDate as NSDate)
        request.sortDescriptors = [NSSortDescriptor(key: "date", ascending: true)]
        
        do {
            return try context.fetch(request)
        } catch {
            print("ChecklistRepository: Failed to fetch recent logs - \(error)")
            return []
        }
    }
    
    // MARK: - Clear User Data
    
    /// Removes all user checklist data (called during reset)
    func clearAllUserData() {
        // Delete all DailyChecklistLog
        let logRequest: NSFetchRequest<DailyChecklistLog> = DailyChecklistLog.fetchRequest()
        
        // Delete all UserChecklistItem
        let itemRequest: NSFetchRequest<UserChecklistItem> = UserChecklistItem.fetchRequest()
        
        do {
            let logs = try context.fetch(logRequest)
            for log in logs {
                context.delete(log)
            }
            
            let items = try context.fetch(itemRequest)
            for item in items {
                context.delete(item)
            }
            
            PersistenceController.shared.save(context: context)
        } catch {
            print("ChecklistRepository: Failed to clear user data - \(error)")
        }
    }
    
    // MARK: - Private Helpers
    
    private func recalculateCompletion(for log: DailyChecklistLog) {
        let completedCount = log.completedDefaultIds.count + log.completedCustomIds.count
        log.completedItemCount = Int16(completedCount)
        
        if log.totalItemCount > 0 {
            log.completionPercentage = Double(completedCount) / Double(log.totalItemCount) * 100
        } else {
            log.completionPercentage = 0
        }
    }
}
