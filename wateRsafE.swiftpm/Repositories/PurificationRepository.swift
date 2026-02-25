// PurificationRepository.swift
// WaterSafe

import CoreData
import Foundation

final class PurificationRepository: @unchecked Sendable {
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext = PersistenceController.shared.viewContext) {
        self.context = context
    }
    
    // MARK: - Fetch Methods
    
    /// Returns all methods sorted by resourceTier order (none, basic, advanced) then sortOrder
    func fetchAllMethods() -> [PurificationMethod] {
        let request = NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
        request.sortDescriptors = [
            NSSortDescriptor(key: "sortOrder", ascending: true)
        ]
        
        do {
            let methods = try context.fetch(request)
            // Sort by resource tier then by sortOrder
            return methods.sorted { m1, m2 in
                if m1.resourceTierSortValue != m2.resourceTierSortValue {
                    return m1.resourceTierSortValue < m2.resourceTierSortValue
                }
                return m1.sortOrder < m2.sortOrder
            }
        } catch {
            print("PurificationRepository: Failed to fetch methods - \(error)")
            return []
        }
    }
    
    /// Returns only methods where at least one UserFavorite references the method's id
    func fetchFavoriteMethods() -> [PurificationMethod] {
        let allMethods = fetchAllMethods()
        return allMethods.filter { isFavorite(methodId: $0.id) }
    }
    
    /// Returns methods matching the search query in name or summary (case-insensitive)
    func fetchMethods(matching query: String) -> [PurificationMethod] {
        guard !query.isEmpty else {
            return fetchAllMethods()
        }
        
        let request = NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
        let lowercasedQuery = query.lowercased()
        request.predicate = NSPredicate(
            format: "name CONTAINS[cd] %@ OR summary CONTAINS[cd] %@",
            lowercasedQuery,
            lowercasedQuery
        )
        request.sortDescriptors = [NSSortDescriptor(key: "sortOrder", ascending: true)]
        
        do {
            return try context.fetch(request)
        } catch {
            print("PurificationRepository: Failed to search methods - \(error)")
            return []
        }
    }
    
    /// Returns a method by name
    func fetchMethod(byName name: String) -> PurificationMethod? {
        let request = NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
        request.predicate = NSPredicate(format: "name ==[cd] %@", name)
        request.fetchLimit = 1
        
        do {
            return try context.fetch(request).first
        } catch {
            print("PurificationRepository: Failed to fetch method by name - \(error)")
            return nil
        }
    }
    
    /// Groups methods by resourceTier
    func fetchMethodsGroupedByTier() -> [(tier: String, displayName: String, methods: [PurificationMethod])] {
        let allMethods = fetchAllMethods()
        
        let tiers: [(tier: String, displayName: String)] = [
            ("none", "No Resources Needed"),
            ("basic", "Basic Resources"),
            ("advanced", "Advanced Resources")
        ]
        
        return tiers.compactMap { tier in
            let methods = allMethods.filter { $0.resourceTier == tier.tier }
            guard !methods.isEmpty else { return nil }
            return (tier: tier.tier, displayName: tier.displayName, methods: methods)
        }
    }
    
    // MARK: - Favorites
    
    /// Returns true if a UserFavorite exists with this methodId
    func isFavorite(methodId: UUID) -> Bool {
        let request = NSFetchRequest<UserFavorite>(entityName: "UserFavorite")
        request.predicate = NSPredicate(format: "methodId == %@", methodId as CVarArg)
        request.fetchLimit = 1
        
        do {
            let count = try context.count(for: request)
            return count > 0
        } catch {
            print("PurificationRepository: Failed to check favorite - \(error)")
            return false
        }
    }
    
    /// Adds or removes a UserFavorite for the given methodId
    func toggleFavorite(methodId: UUID) {
        if isFavorite(methodId: methodId) {
            removeFavorite(methodId: methodId)
        } else {
            addFavorite(methodId: methodId)
        }
    }
    
    private func addFavorite(methodId: UUID) {
        // Find the method
        let methodRequest = NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
        methodRequest.predicate = NSPredicate(format: "id == %@", methodId as CVarArg)
        methodRequest.fetchLimit = 1
        
        do {
            guard let method = try context.fetch(methodRequest).first else { return }
            
            let favorite = UserFavorite(context: context)
            favorite.id = UUID()
            favorite.methodId = methodId
            favorite.dateFavorited = Date()
            favorite.method = method
            
            PersistenceController.shared.save(context: context)
        } catch {
            print("PurificationRepository: Failed to add favorite - \(error)")
        }
    }
    
    private func removeFavorite(methodId: UUID) {
        let request = NSFetchRequest<UserFavorite>(entityName: "UserFavorite")
        request.predicate = NSPredicate(format: "methodId == %@", methodId as CVarArg)
        
        do {
            let favorites = try context.fetch(request)
            for favorite in favorites {
                context.delete(favorite)
            }
            PersistenceController.shared.save(context: context)
        } catch {
            print("PurificationRepository: Failed to remove favorite - \(error)")
        }
    }
    
    // MARK: - Clear User Data
    
    /// Removes all UserFavorite entries (called during reset)
    func clearAllFavorites() {
        let request: NSFetchRequest<UserFavorite> = UserFavorite.fetchRequest()
        
        do {
            let favorites = try context.fetch(request)
            for favorite in favorites {
                context.delete(favorite)
            }
            PersistenceController.shared.save(context: context)
        } catch {
            print("PurificationRepository: Failed to clear favorites - \(error)")
        }
    }
}
