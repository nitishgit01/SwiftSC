// CoreDataModels.swift
// WaterSafe - NSManagedObject subclasses

import CoreData
import Foundation

// MARK: - PurificationMethod

@objc(PurificationMethod)
public class PurificationMethod: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<PurificationMethod> {
        return NSFetchRequest<PurificationMethod>(entityName: "PurificationMethod")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var resourceTier: String
    @NSManaged public var summary: String
    @NSManaged public var effectivenessLevel: String
    @NSManaged public var removesPathogensJSON: String
    @NSManaged public var materialsJSON: String
    @NSManaged public var stepsJSON: String
    @NSManaged public var limitationsText: String
    @NSManaged public var warningsText: String?
    @NSManaged public var altitudeNoteText: String?
    @NSManaged public var dosageTableJSON: String?
    @NSManaged public var illustrationAsset: String
    @NSManaged public var sortOrder: Int16
    @NSManaged public var favorites: NSSet?
    @NSManaged public var logEntries: NSSet?
    
    // Computed properties for decoded JSON
    var materials: [Material] {
        guard let data = materialsJSON.data(using: .utf8) else { return [] }
        return (try? JSONDecoder().decode([Material].self, from: data)) ?? []
    }
    
    var steps: [Step] {
        guard let data = stepsJSON.data(using: .utf8) else { return [] }
        return (try? JSONDecoder().decode([Step].self, from: data)) ?? []
    }
    
    var removesPathogens: [String: Bool] {
        guard let data = removesPathogensJSON.data(using: .utf8) else { return [:] }
        return (try? JSONDecoder().decode([String: Bool].self, from: data)) ?? [:]
    }
    
    var resourceTierSortValue: Int {
        switch resourceTier {
        case "none": return 0
        case "basic": return 1
        case "advanced": return 2
        default: return 3
        }
    }
}

struct Material: Codable, Identifiable {
    var id: String { name }
    let name: String
    let illustrationAsset: String?
}

struct Step: Codable, Identifiable {
    var id: Int { stepNumber }
    let stepNumber: Int
    let text: String
    let illustrationAsset: String?
}

// MARK: - ContaminationIndicator

@objc(ContaminationIndicator)
public class ContaminationIndicator: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<ContaminationIndicator> {
        return NSFetchRequest<ContaminationIndicator>(entityName: "ContaminationIndicator")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var sense: String
    @NSManaged public var riskLevel: String
    @NSManaged public var appearanceDescription: String
    @NSManaged public var likelyCause: String
    @NSManaged public var healthRisk: String
    @NSManaged public var recommendedAction: String
    @NSManaged public var illustrationAsset: String
    @NSManaged public var hasSafetyWarning: Bool
    @NSManaged public var safetyWarningText: String?
    @NSManaged public var sortOrder: Int16
}

// MARK: - DiseasePreventionTopic

@objc(DiseasePreventionTopic)
public class DiseasePreventionTopic: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<DiseasePreventionTopic> {
        return NSFetchRequest<DiseasePreventionTopic>(entityName: "DiseasePreventionTopic")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var title: String
    @NSManaged public var category: String
    @NSManaged public var whyItMatters: String
    @NSManaged public var stepsJSON: String
    @NSManaged public var specialContentJSON: String?
    @NSManaged public var illustrationAsset: String
    @NSManaged public var sortOrder: Int16
}

// MARK: - FilterGuide

@objc(FilterGuide)
public class FilterGuide: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<FilterGuide> {
        return NSFetchRequest<FilterGuide>(entityName: "FilterGuide")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var filterType: String
    @NSManaged public var summary: String
    @NSManaged public var difficultyLevel: String
    @NSManaged public var estimatedMinutes: Int16
    @NSManaged public var materialsJSON: String
    @NSManaged public var stepsJSON: String
    @NSManaged public var videoAsset: String
    @NSManaged public var effectivenessJSON: String
    @NSManaged public var warningText: String
    @NSManaged public var illustrationAsset: String
    @NSManaged public var sortOrder: Int16
}

// MARK: - DefaultChecklistItem

@objc(DefaultChecklistItem)
public class DefaultChecklistItem: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<DefaultChecklistItem> {
        return NSFetchRequest<DefaultChecklistItem>(entityName: "DefaultChecklistItem")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var text: String
    @NSManaged public var tooltipText: String
    @NSManaged public var sortOrder: Int16
    @NSManaged public var isDeepLink: Bool
    @NSManaged public var deepLinkTarget: String?
}

// MARK: - TipOfTheDay

@objc(TipOfTheDay)
public class TipOfTheDay: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<TipOfTheDay> {
        return NSFetchRequest<TipOfTheDay>(entityName: "TipOfTheDay")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var title: String
    @NSManaged public var body: String
    @NSManaged public var iconName: String
    @NSManaged public var sortOrder: Int16
}

// MARK: - PreseededWaterSource

@objc(PreseededWaterSource)
public class PreseededWaterSource: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<PreseededWaterSource> {
        return NSFetchRequest<PreseededWaterSource>(entityName: "PreseededWaterSource")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var sourceType: String
    @NSManaged public var riskLevel: String
    @NSManaged public var riskFactors: String
    @NSManaged public var recommendedMethodId: UUID?
    @NSManaged public var latitude: Double
    @NSManaged public var longitude: Double
    @NSManaged public var region: String
}

// MARK: - UserWaterSource

@objc(UserWaterSource)
public class UserWaterSource: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserWaterSource> {
        return NSFetchRequest<UserWaterSource>(entityName: "UserWaterSource")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var sourceType: String
    @NSManaged public var riskLevel: String
    @NSManaged public var riskFactors: String?
    @NSManaged public var notes: String?
    @NSManaged public var latitude: Double
    @NSManaged public var longitude: Double
    @NSManaged public var hasLocation: Bool
    @NSManaged public var dateAdded: Date
    @NSManaged public var recommendedMethodId: UUID?
    @NSManaged public var logEntries: NSSet?
}

// MARK: - WaterQualityLog

@objc(WaterQualityLog)
public class WaterQualityLog: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<WaterQualityLog> {
        return NSFetchRequest<WaterQualityLog>(entityName: "WaterQualityLog")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var date: Date
    @NSManaged public var turbidity: Int16
    @NSManaged public var smell: Int16
    @NSManaged public var notes: String?
    @NSManaged public var photoPath: String?
    @NSManaged public var visionAssessment: String?
    @NSManaged public var waterSourceName: String
    @NSManaged public var purificationMethodName: String
    @NSManaged public var dateCreated: Date
    @NSManaged public var userWaterSource: UserWaterSource?
    @NSManaged public var purificationMethod: PurificationMethod?
}

// MARK: - DailyChecklistLog

@objc(DailyChecklistLog)
public class DailyChecklistLog: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<DailyChecklistLog> {
        return NSFetchRequest<DailyChecklistLog>(entityName: "DailyChecklistLog")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var date: Date
    @NSManaged public var completedDefaultItemIds: String
    @NSManaged public var completedCustomItemIds: String
    @NSManaged public var totalItemCount: Int16
    @NSManaged public var completedItemCount: Int16
    @NSManaged public var completionPercentage: Double
    @NSManaged public var customItems: NSSet?
    
    var completedDefaultIds: [UUID] {
        get {
            guard let data = completedDefaultItemIds.data(using: .utf8) else { return [] }
            let strings = (try? JSONDecoder().decode([String].self, from: data)) ?? []
            return strings.compactMap { UUID(uuidString: $0) }
        }
        set {
            let strings = newValue.map { $0.uuidString }
            if let data = try? JSONEncoder().encode(strings),
               let json = String(data: data, encoding: .utf8) {
                completedDefaultItemIds = json
            }
        }
    }
    
    var completedCustomIds: [UUID] {
        get {
            guard let data = completedCustomItemIds.data(using: .utf8) else { return [] }
            let strings = (try? JSONDecoder().decode([String].self, from: data)) ?? []
            return strings.compactMap { UUID(uuidString: $0) }
        }
        set {
            let strings = newValue.map { $0.uuidString }
            if let data = try? JSONEncoder().encode(strings),
               let json = String(data: data, encoding: .utf8) {
                completedCustomItemIds = json
            }
        }
    }
}

// MARK: - UserChecklistItem

@objc(UserChecklistItem)
public class UserChecklistItem: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserChecklistItem> {
        return NSFetchRequest<UserChecklistItem>(entityName: "UserChecklistItem")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var text: String
    @NSManaged public var sortOrder: Int16
    @NSManaged public var dateAdded: Date
    @NSManaged public var isActive: Bool
    @NSManaged public var dailyLog: DailyChecklistLog?
}

// MARK: - UserFavorite

@objc(UserFavorite)
public class UserFavorite: NSManagedObject {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserFavorite> {
        return NSFetchRequest<UserFavorite>(entityName: "UserFavorite")
    }
    
    @NSManaged public var id: UUID
    @NSManaged public var methodId: UUID
    @NSManaged public var dateFavorited: Date
    @NSManaged public var method: PurificationMethod?
}
