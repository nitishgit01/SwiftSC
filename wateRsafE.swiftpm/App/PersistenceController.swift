// PersistenceController.swift
// WaterSafe

import CoreData
import Foundation

final class PersistenceController: @unchecked Sendable {
    
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    private init() {
        // Create the managed object model programmatically
        let model = PersistenceController.createManagedObjectModel()
        container = NSPersistentContainer(name: "WaterSafe", managedObjectModel: model)
        
        let description = container.persistentStoreDescriptions.first
        description?.setOption(
            true as NSNumber,
            forKey: NSMigratePersistentStoresAutomaticallyOption
        )
        description?.setOption(
            true as NSNumber,
            forKey: NSInferMappingModelAutomaticallyOption
        )
        
        container.loadPersistentStores { description, error in
            if let error {
                fatalError("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergePolicy.mergeByPropertyObjectTrump
    }
    
    var viewContext: NSManagedObjectContext {
        container.viewContext
    }
    
    func newBackgroundContext() -> NSManagedObjectContext {
        container.newBackgroundContext()
    }
    
    func save(context: NSManagedObjectContext) {
        guard context.hasChanges else { return }
        do {
            try context.save()
        } catch {
            print("Core Data save error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Programmatic Core Data Model
    
    private static func createManagedObjectModel() -> NSManagedObjectModel {
        let model = NSManagedObjectModel()
        
        // Create all entities
        let purificationMethod = createPurificationMethodEntity()
        let contaminationIndicator = createContaminationIndicatorEntity()
        let diseasePreventionTopic = createDiseasePreventionTopicEntity()
        let filterGuide = createFilterGuideEntity()
        let defaultChecklistItem = createDefaultChecklistItemEntity()
        let tipOfTheDay = createTipOfTheDayEntity()
        let preseededWaterSource = createPreseededWaterSourceEntity()
        let userWaterSource = createUserWaterSourceEntity()
        let waterQualityLog = createWaterQualityLogEntity()
        let dailyChecklistLog = createDailyChecklistLogEntity()
        let userChecklistItem = createUserChecklistItemEntity()
        let userFavorite = createUserFavoriteEntity()
        
        // Set up relationships
        setupRelationships(
            purificationMethod: purificationMethod,
            userFavorite: userFavorite,
            waterQualityLog: waterQualityLog,
            userWaterSource: userWaterSource,
            dailyChecklistLog: dailyChecklistLog,
            userChecklistItem: userChecklistItem
        )
        
        model.entities = [
            purificationMethod,
            contaminationIndicator,
            diseasePreventionTopic,
            filterGuide,
            defaultChecklistItem,
            tipOfTheDay,
            preseededWaterSource,
            userWaterSource,
            waterQualityLog,
            dailyChecklistLog,
            userChecklistItem,
            userFavorite
        ]
        
        return model
    }
    
    // MARK: - Entity Definitions
    
    private static func createPurificationMethodEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "PurificationMethod"
        entity.managedObjectClassName = "PurificationMethod"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "name", type: .stringAttributeType, optional: false),
            createAttribute(name: "resourceTier", type: .stringAttributeType, optional: false),
            createAttribute(name: "summary", type: .stringAttributeType, optional: false),
            createAttribute(name: "effectivenessLevel", type: .stringAttributeType, optional: false),
            createAttribute(name: "removesPathogensJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "materialsJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "stepsJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "limitationsText", type: .stringAttributeType, optional: false),
            createAttribute(name: "warningsText", type: .stringAttributeType, optional: true),
            createAttribute(name: "altitudeNoteText", type: .stringAttributeType, optional: true),
            createAttribute(name: "dosageTableJSON", type: .stringAttributeType, optional: true),
            createAttribute(name: "illustrationAsset", type: .stringAttributeType, optional: false),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createContaminationIndicatorEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "ContaminationIndicator"
        entity.managedObjectClassName = "ContaminationIndicator"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "name", type: .stringAttributeType, optional: false),
            createAttribute(name: "sense", type: .stringAttributeType, optional: false),
            createAttribute(name: "riskLevel", type: .stringAttributeType, optional: false),
            createAttribute(name: "appearanceDescription", type: .stringAttributeType, optional: false),
            createAttribute(name: "likelyCause", type: .stringAttributeType, optional: false),
            createAttribute(name: "healthRisk", type: .stringAttributeType, optional: false),
            createAttribute(name: "recommendedAction", type: .stringAttributeType, optional: false),
            createAttribute(name: "illustrationAsset", type: .stringAttributeType, optional: false),
            createAttribute(name: "hasSafetyWarning", type: .booleanAttributeType, optional: false),
            createAttribute(name: "safetyWarningText", type: .stringAttributeType, optional: true),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createDiseasePreventionTopicEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "DiseasePreventionTopic"
        entity.managedObjectClassName = "DiseasePreventionTopic"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "title", type: .stringAttributeType, optional: false),
            createAttribute(name: "category", type: .stringAttributeType, optional: false),
            createAttribute(name: "whyItMatters", type: .stringAttributeType, optional: false),
            createAttribute(name: "stepsJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "specialContentJSON", type: .stringAttributeType, optional: true),
            createAttribute(name: "illustrationAsset", type: .stringAttributeType, optional: false),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createFilterGuideEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "FilterGuide"
        entity.managedObjectClassName = "FilterGuide"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "name", type: .stringAttributeType, optional: false),
            createAttribute(name: "filterType", type: .stringAttributeType, optional: false),
            createAttribute(name: "summary", type: .stringAttributeType, optional: false),
            createAttribute(name: "difficultyLevel", type: .stringAttributeType, optional: false),
            createAttribute(name: "estimatedMinutes", type: .integer16AttributeType, optional: false),
            createAttribute(name: "materialsJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "stepsJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "videoAsset", type: .stringAttributeType, optional: false),
            createAttribute(name: "effectivenessJSON", type: .stringAttributeType, optional: false),
            createAttribute(name: "warningText", type: .stringAttributeType, optional: false),
            createAttribute(name: "illustrationAsset", type: .stringAttributeType, optional: false),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createDefaultChecklistItemEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "DefaultChecklistItem"
        entity.managedObjectClassName = "DefaultChecklistItem"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "text", type: .stringAttributeType, optional: false),
            createAttribute(name: "tooltipText", type: .stringAttributeType, optional: false),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false),
            createAttribute(name: "isDeepLink", type: .booleanAttributeType, optional: false),
            createAttribute(name: "deepLinkTarget", type: .stringAttributeType, optional: true)
        ]
        
        return entity
    }
    
    private static func createTipOfTheDayEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "TipOfTheDay"
        entity.managedObjectClassName = "TipOfTheDay"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "title", type: .stringAttributeType, optional: false),
            createAttribute(name: "body", type: .stringAttributeType, optional: false),
            createAttribute(name: "iconName", type: .stringAttributeType, optional: false),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createPreseededWaterSourceEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "PreseededWaterSource"
        entity.managedObjectClassName = "PreseededWaterSource"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "name", type: .stringAttributeType, optional: false),
            createAttribute(name: "sourceType", type: .stringAttributeType, optional: false),
            createAttribute(name: "riskLevel", type: .stringAttributeType, optional: false),
            createAttribute(name: "riskFactors", type: .stringAttributeType, optional: false),
            createAttribute(name: "recommendedMethodId", type: .UUIDAttributeType, optional: true),
            createAttribute(name: "latitude", type: .doubleAttributeType, optional: false),
            createAttribute(name: "longitude", type: .doubleAttributeType, optional: false),
            createAttribute(name: "region", type: .stringAttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createUserWaterSourceEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "UserWaterSource"
        entity.managedObjectClassName = "UserWaterSource"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "name", type: .stringAttributeType, optional: false),
            createAttribute(name: "sourceType", type: .stringAttributeType, optional: false),
            createAttribute(name: "riskLevel", type: .stringAttributeType, optional: false),
            createAttribute(name: "riskFactors", type: .stringAttributeType, optional: true),
            createAttribute(name: "notes", type: .stringAttributeType, optional: true),
            createAttribute(name: "latitude", type: .doubleAttributeType, optional: true),
            createAttribute(name: "longitude", type: .doubleAttributeType, optional: true),
            createAttribute(name: "hasLocation", type: .booleanAttributeType, optional: false),
            createAttribute(name: "dateAdded", type: .dateAttributeType, optional: false),
            createAttribute(name: "recommendedMethodId", type: .UUIDAttributeType, optional: true)
        ]
        
        return entity
    }
    
    private static func createWaterQualityLogEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "WaterQualityLog"
        entity.managedObjectClassName = "WaterQualityLog"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "date", type: .dateAttributeType, optional: false),
            createAttribute(name: "turbidity", type: .integer16AttributeType, optional: false),
            createAttribute(name: "smell", type: .integer16AttributeType, optional: false),
            createAttribute(name: "notes", type: .stringAttributeType, optional: true),
            createAttribute(name: "photoPath", type: .stringAttributeType, optional: true),
            createAttribute(name: "visionAssessment", type: .stringAttributeType, optional: true),
            createAttribute(name: "waterSourceName", type: .stringAttributeType, optional: false),
            createAttribute(name: "purificationMethodName", type: .stringAttributeType, optional: false),
            createAttribute(name: "dateCreated", type: .dateAttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createDailyChecklistLogEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "DailyChecklistLog"
        entity.managedObjectClassName = "DailyChecklistLog"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "date", type: .dateAttributeType, optional: false),
            createAttribute(name: "completedDefaultItemIds", type: .stringAttributeType, optional: false),
            createAttribute(name: "completedCustomItemIds", type: .stringAttributeType, optional: false),
            createAttribute(name: "totalItemCount", type: .integer16AttributeType, optional: false),
            createAttribute(name: "completedItemCount", type: .integer16AttributeType, optional: false),
            createAttribute(name: "completionPercentage", type: .doubleAttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createUserChecklistItemEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "UserChecklistItem"
        entity.managedObjectClassName = "UserChecklistItem"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "text", type: .stringAttributeType, optional: false),
            createAttribute(name: "sortOrder", type: .integer16AttributeType, optional: false),
            createAttribute(name: "dateAdded", type: .dateAttributeType, optional: false),
            createAttribute(name: "isActive", type: .booleanAttributeType, optional: false)
        ]
        
        return entity
    }
    
    private static func createUserFavoriteEntity() -> NSEntityDescription {
        let entity = NSEntityDescription()
        entity.name = "UserFavorite"
        entity.managedObjectClassName = "UserFavorite"
        
        entity.properties = [
            createAttribute(name: "id", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "methodId", type: .UUIDAttributeType, optional: false),
            createAttribute(name: "dateFavorited", type: .dateAttributeType, optional: false)
        ]
        
        return entity
    }
    
    // MARK: - Relationships Setup
    
    private static func setupRelationships(
        purificationMethod: NSEntityDescription,
        userFavorite: NSEntityDescription,
        waterQualityLog: NSEntityDescription,
        userWaterSource: NSEntityDescription,
        dailyChecklistLog: NSEntityDescription,
        userChecklistItem: NSEntityDescription
    ) {
        // PurificationMethod <-> UserFavorite (one-to-many)
        let methodToFavorites = NSRelationshipDescription()
        methodToFavorites.name = "favorites"
        methodToFavorites.destinationEntity = userFavorite
        methodToFavorites.isOptional = true
        methodToFavorites.deleteRule = .cascadeDeleteRule
        methodToFavorites.maxCount = 0 // to-many
        
        let favoriteToMethod = NSRelationshipDescription()
        favoriteToMethod.name = "method"
        favoriteToMethod.destinationEntity = purificationMethod
        favoriteToMethod.isOptional = true
        favoriteToMethod.deleteRule = .nullifyDeleteRule
        favoriteToMethod.maxCount = 1 // to-one
        
        methodToFavorites.inverseRelationship = favoriteToMethod
        favoriteToMethod.inverseRelationship = methodToFavorites
        
        purificationMethod.properties.append(methodToFavorites)
        userFavorite.properties.append(favoriteToMethod)
        
        // PurificationMethod <-> WaterQualityLog (one-to-many)
        let methodToLogs = NSRelationshipDescription()
        methodToLogs.name = "logEntries"
        methodToLogs.destinationEntity = waterQualityLog
        methodToLogs.isOptional = true
        methodToLogs.deleteRule = .nullifyDeleteRule
        methodToLogs.maxCount = 0
        
        let logToMethod = NSRelationshipDescription()
        logToMethod.name = "purificationMethod"
        logToMethod.destinationEntity = purificationMethod
        logToMethod.isOptional = true
        logToMethod.deleteRule = .nullifyDeleteRule
        logToMethod.maxCount = 1
        
        methodToLogs.inverseRelationship = logToMethod
        logToMethod.inverseRelationship = methodToLogs
        
        purificationMethod.properties.append(methodToLogs)
        waterQualityLog.properties.append(logToMethod)
        
        // UserWaterSource <-> WaterQualityLog (one-to-many)
        let sourceToLogs = NSRelationshipDescription()
        sourceToLogs.name = "logEntries"
        sourceToLogs.destinationEntity = waterQualityLog
        sourceToLogs.isOptional = true
        sourceToLogs.deleteRule = .nullifyDeleteRule
        sourceToLogs.maxCount = 0
        
        let logToSource = NSRelationshipDescription()
        logToSource.name = "userWaterSource"
        logToSource.destinationEntity = userWaterSource
        logToSource.isOptional = true
        logToSource.deleteRule = .nullifyDeleteRule
        logToSource.maxCount = 1
        
        sourceToLogs.inverseRelationship = logToSource
        logToSource.inverseRelationship = sourceToLogs
        
        userWaterSource.properties.append(sourceToLogs)
        waterQualityLog.properties.append(logToSource)
        
        // DailyChecklistLog <-> UserChecklistItem (one-to-many)
        let checklistLogToItems = NSRelationshipDescription()
        checklistLogToItems.name = "customItems"
        checklistLogToItems.destinationEntity = userChecklistItem
        checklistLogToItems.isOptional = true
        checklistLogToItems.deleteRule = .nullifyDeleteRule
        checklistLogToItems.maxCount = 0
        
        let itemToChecklistLog = NSRelationshipDescription()
        itemToChecklistLog.name = "dailyLog"
        itemToChecklistLog.destinationEntity = dailyChecklistLog
        itemToChecklistLog.isOptional = true
        itemToChecklistLog.deleteRule = .nullifyDeleteRule
        itemToChecklistLog.maxCount = 1
        
        checklistLogToItems.inverseRelationship = itemToChecklistLog
        itemToChecklistLog.inverseRelationship = checklistLogToItems
        
        dailyChecklistLog.properties.append(checklistLogToItems)
        userChecklistItem.properties.append(itemToChecklistLog)
    }
    
    // MARK: - Helper
    
    private static func createAttribute(name: String, type: NSAttributeType, optional: Bool) -> NSAttributeDescription {
        let attribute = NSAttributeDescription()
        attribute.name = name
        attribute.attributeType = type
        attribute.isOptional = optional
        return attribute
    }
}
