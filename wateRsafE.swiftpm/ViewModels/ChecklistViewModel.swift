// ChecklistViewModel.swift
// WaterSafe

import Foundation
import SwiftUI

@MainActor
final class ChecklistViewModel: ObservableObject {
    
    @Published var defaultItems: [DefaultChecklistItem] = []
    @Published var customItems: [UserChecklistItem] = []
    @Published var completionPercentage: Double = 0
    @Published var completedCount: Int = 0
    @Published var totalCount: Int = 0
    @Published var showAddItemSheet: Bool = false
    @Published var newItemText: String = ""
    @Published var isEditMode: Bool = false
    
    private let repository: ChecklistRepository
    private var todayLog: DailyChecklistLog?
    
    init(repository: ChecklistRepository = ChecklistRepository()) {
        self.repository = repository
        loadData()
    }
    
    // MARK: - Public Methods
    
    func loadData() {
        defaultItems = repository.fetchDefaultItems()
        customItems = repository.fetchCustomItems()
        todayLog = repository.fetchOrCreateTodayLog()
        refreshCompletionStats()
    }
    
    func toggleItem(itemId: UUID, isDefault: Bool) {
        repository.toggleItem(itemId: itemId, isDefault: isDefault)
        refreshCompletionStats()
    }
    
    func isItemCompleted(itemId: UUID, isDefault: Bool) -> Bool {
        return repository.isItemCompleted(itemId: itemId, isDefault: isDefault)
    }
    
    func addCustomItem() {
        let trimmed = newItemText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        repository.addCustomItem(text: trimmed)
        newItemText = ""
        showAddItemSheet = false
        
        // Reload data
        customItems = repository.fetchCustomItems()
        refreshCompletionStats()
    }
    
    func removeCustomItem(id: UUID) {
        repository.removeCustomItem(id: id)
        customItems = repository.fetchCustomItems()
        refreshCompletionStats()
    }
    
    func removeCustomItem(at offsets: IndexSet) {
        for index in offsets {
            guard index < customItems.count else { continue }
            removeCustomItem(id: customItems[index].id)
        }
    }
    
    func moveCustomItem(from source: IndexSet, to destination: Int) {
        var items = customItems
        items.move(fromOffsets: source, toOffset: destination)
        let ids = items.map { $0.id }
        repository.reorderCustomItems(ids: ids)
        customItems = repository.fetchCustomItems()
    }
    
    func refreshCompletionStats() {
        todayLog = repository.fetchOrCreateTodayLog()
        guard let log = todayLog else {
            totalCount = defaultItems.count + customItems.count
            completedCount = 0
            completionPercentage = 0
            return
        }
        
        totalCount = Int(log.totalItemCount)
        completedCount = Int(log.completedItemCount)
        completionPercentage = log.completionPercentage
    }
    
    // MARK: - Computed Properties
    
    var todayDateString: String {
        Date().formattedDayString
    }
    
    var progressText: String {
        "\(completedCount) of \(totalCount)"
    }
    
    var canAddItem: Bool {
        !newItemText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        newItemText.count <= 80
    }
    
    var characterCount: Int {
        newItemText.count
    }
}
