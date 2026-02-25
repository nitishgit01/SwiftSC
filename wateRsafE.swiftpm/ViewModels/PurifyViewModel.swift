// PurifyViewModel.swift
// WaterSafe

import Foundation
import SwiftUI

@MainActor
final class PurifyViewModel: ObservableObject {
    
    @Published var allMethods: [PurificationMethod] = []
    @Published var displayedMethods: [PurificationMethod] = []
    @Published var searchText: String = "" {
        didSet { applyFilters() }
    }
    @Published var selectedFilter: MethodFilter = .all {
        didSet { applyFilters() }
    }
    @Published private(set) var favoriteMethodIds: Set<UUID> = []
    
    enum MethodFilter: String, CaseIterable {
        case all = "All"
        case favorites = "Favorites"
        case byResource = "By Resource"
    }
    
    private let repository: PurificationRepository
    
    init(repository: PurificationRepository = PurificationRepository()) {
        self.repository = repository
        loadMethods()
    }
    
    // MARK: - Public Methods
    
    func loadMethods() {
        allMethods = repository.fetchAllMethods()
        refreshFavoriteIds()
        applyFilters()
    }
    
    func applyFilters() {
        var methods: [PurificationMethod]
        
        // Apply search filter
        if searchText.isEmpty {
            methods = allMethods
        } else {
            methods = repository.fetchMethods(matching: searchText)
        }
        
        // Apply category filter
        switch selectedFilter {
        case .all:
            displayedMethods = methods
        case .favorites:
            displayedMethods = methods.filter { favoriteMethodIds.contains($0.id) }
        case .byResource:
            displayedMethods = methods // Grouping handled separately
        }
    }
    
    /// Groups methods by resourceTier when selectedFilter == .byResource
    var groupedMethods: [(tier: String, displayName: String, methods: [PurificationMethod])] {
        guard selectedFilter == .byResource else { return [] }
        
        let methods = searchText.isEmpty ? allMethods : repository.fetchMethods(matching: searchText)
        
        let tiers: [(tier: String, displayName: String)] = [
            ("none", "No Resources Needed"),
            ("basic", "Basic Resources"),
            ("advanced", "Advanced Resources")
        ]
        
        return tiers.compactMap { tier in
            let tierMethods = methods.filter { $0.resourceTier == tier.tier }
            guard !tierMethods.isEmpty else { return nil }
            return (tier: tier.tier, displayName: tier.displayName, methods: tierMethods)
        }
    }
    
    func toggleFavorite(methodId: UUID) {
        repository.toggleFavorite(methodId: methodId)
        refreshFavoriteIds()
        
        // Re-apply filters if viewing favorites
        if selectedFilter == .favorites {
            applyFilters()
        }
    }
    
    func isFavorite(methodId: UUID) -> Bool {
        return favoriteMethodIds.contains(methodId)
    }
    
    // MARK: - Private
    
    private func refreshFavoriteIds() {
        let favorites = repository.fetchFavoriteMethods()
        favoriteMethodIds = Set(favorites.map { $0.id })
    }
}
