// HomeViewModel.swift
// WaterSafe

import Foundation
import SwiftUI

@MainActor
final class HomeViewModel: ObservableObject {
    
    @Published var todaysTip: TipOfTheDay?
    @Published var completedCount: Int = 0
    @Published var totalCount: Int = 7
    @Published var completionPercentage: Double = 0
    @Published var showEmergencyModal: Bool = false
    @Published var boilingMethod: PurificationMethod?
    
    private let homeRepository: HomeRepository
    private let checklistRepository: ChecklistRepository
    
    init(
        homeRepository: HomeRepository = HomeRepository(),
        checklistRepository: ChecklistRepository = ChecklistRepository()
    ) {
        self.homeRepository = homeRepository
        self.checklistRepository = checklistRepository
        loadData()
    }
    
    // MARK: - Public Methods
    
    func loadData() {
        loadTodaysTip()
        loadChecklistProgress()
        loadBoilingMethod()
    }
    
    func loadTodaysTip() {
        todaysTip = homeRepository.fetchTodaysTip()
    }
    
    func loadChecklistProgress() {
        // Ensure today's log exists
        let log = checklistRepository.fetchOrCreateTodayLog()
        
        totalCount = Int(log.totalItemCount)
        completedCount = Int(log.completedItemCount)
        completionPercentage = log.completionPercentage
    }
    
    func loadBoilingMethod() {
        boilingMethod = homeRepository.fetchBoilingMethod()
    }
    
    // MARK: - Computed Properties
    
    var todayDateString: String {
        Date().formattedDayString
    }
    
    var shortDateString: String {
        Date().shortFormattedString
    }
    
    var progressText: String {
        "\(completedCount) of \(totalCount)"
    }
    
    var hasChecklistProgress: Bool {
        totalCount > 0
    }
}
