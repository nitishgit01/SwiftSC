// SeedDataLoader.swift
// WaterSafe

import CoreData
import Foundation

// MARK: - Codable Structs for Seed Data

struct SeedPayload: Codable {
    let purificationMethods: [SeedPurificationMethod]
    let defaultChecklistItems: [SeedChecklistItem]
    let tipsOfTheDay: [SeedTip]
    // Future seed entities - parsed but not yet fully inserted
    let contaminationIndicators: [SeedContaminationIndicator]?
    let diseasePreventionTopics: [SeedDiseasePreventionTopic]?
    let filterGuides: [SeedFilterGuide]?
    let preseededWaterSources: [SeedWaterSource]?
}

struct SeedPurificationMethod: Codable {
    let id: String
    let name: String
    let resourceTier: String
    let summary: String
    let effectivenessLevel: String
    let removesPathogens: [String: Bool]
    let materials: [SeedMaterial]
    let steps: [SeedStep]
    let limitations: String
    let warnings: String?
    let altitudeNote: String?
    let dosageTable: String?
    let illustrationAsset: String
    let sortOrder: Int
}

struct SeedMaterial: Codable {
    let name: String
    let illustrationAsset: String?
}

struct SeedStep: Codable {
    let stepNumber: Int
    let text: String
    let illustrationAsset: String?
}

struct SeedChecklistItem: Codable {
    let id: String
    let text: String
    let tooltipText: String
    let sortOrder: Int
    let isDeepLink: Bool
    let deepLinkTarget: String?
}

struct SeedTip: Codable {
    let id: String
    let title: String
    let body: String
    let iconName: String
    let sortOrder: Int
}

struct SeedContaminationIndicator: Codable {
    let id: String
    let name: String
    let sense: String
    let riskLevel: String
    let appearanceDescription: String
    let likelyCause: String
    let healthRisk: String
    let recommendedAction: String
    let illustrationAsset: String
    let hasSafetyWarning: Bool
    let safetyWarningText: String?
    let sortOrder: Int
}

struct SeedDiseasePreventionTopic: Codable {
    let id: String
    let title: String
    let category: String
    let whyItMatters: String
    let steps: [SeedStep]
    let specialContent: String?
    let illustrationAsset: String
    let sortOrder: Int
}

struct SeedFilterGuide: Codable {
    let id: String
    let name: String
    let filterType: String
    let summary: String
    let difficultyLevel: String
    let estimatedMinutes: Int
    let materials: [SeedMaterial]
    let steps: [SeedStep]
    let videoAsset: String
    let effectiveness: [String: Bool]
    let warningText: String
    let illustrationAsset: String
    let sortOrder: Int
}

struct SeedWaterSource: Codable {
    let id: String
    let name: String
    let sourceType: String
    let riskLevel: String
    let riskFactors: String
    let recommendedMethodId: String?
    let latitude: Double
    let longitude: Double
    let region: String
}

// MARK: - Seed Data Loader

final class SeedDataLoader: @unchecked Sendable {
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func seedIfNeeded() {
        guard !UserDefaults.standard.bool(forKey: UserDefaultsKeys.hasSeededData) else { 
            print("WaterSafe: Seed data already loaded, skipping.")
            return 
        }
        
        guard let url = Bundle.main.url(forResource: "seed", withExtension: "json"),
              let data = try? Data(contentsOf: url)
        else {
            print("WaterSafe: Could not find seed.json in bundle.")
            return
        }
        
        do {
            let payload = try JSONDecoder().decode(SeedPayload.self, from: data)
            
            context.performAndWait {
                insertPurificationMethods(payload.purificationMethods)
                insertDefaultChecklistItems(payload.defaultChecklistItems)
                insertTipsOfTheDay(payload.tipsOfTheDay)
                
                // Future entities - stubs for now
                if let indicators = payload.contaminationIndicators {
                    print("WaterSafe: \(indicators.count) contamination indicators ready for future implementation")
                }
                if let topics = payload.diseasePreventionTopics {
                    print("WaterSafe: \(topics.count) disease prevention topics ready for future implementation")
                }
                if let guides = payload.filterGuides {
                    print("WaterSafe: \(guides.count) filter guides ready for future implementation")
                }
                if let sources = payload.preseededWaterSources {
                    print("WaterSafe: \(sources.count) water sources ready for future implementation")
                }
                
                PersistenceController.shared.save(context: context)
                UserDefaults.standard.set(true, forKey: UserDefaultsKeys.hasSeededData)
                print("WaterSafe: Seed data loaded successfully.")
            }
        } catch {
            print("WaterSafe: Seed data decode failed: \(error)")
        }
    }
    
    private func insertPurificationMethods(_ methods: [SeedPurificationMethod]) {
        for m in methods {
            let entity = PurificationMethod(context: context)
            entity.id = UUID(uuidString: m.id) ?? UUID()
            entity.name = m.name
            entity.resourceTier = m.resourceTier
            entity.summary = m.summary
            entity.effectivenessLevel = m.effectivenessLevel
            entity.removesPathogensJSON = encodeJSON(m.removesPathogens) ?? "{}"
            entity.materialsJSON = encodeJSON(m.materials) ?? "[]"
            entity.stepsJSON = encodeJSON(m.steps) ?? "[]"
            entity.limitationsText = m.limitations
            entity.warningsText = m.warnings
            entity.altitudeNoteText = m.altitudeNote
            entity.dosageTableJSON = m.dosageTable
            entity.illustrationAsset = m.illustrationAsset
            entity.sortOrder = Int16(m.sortOrder)
        }
    }
    
    private func insertDefaultChecklistItems(_ items: [SeedChecklistItem]) {
        for item in items {
            let entity = DefaultChecklistItem(context: context)
            entity.id = UUID(uuidString: item.id) ?? UUID()
            entity.text = item.text
            entity.tooltipText = item.tooltipText
            entity.sortOrder = Int16(item.sortOrder)
            entity.isDeepLink = item.isDeepLink
            entity.deepLinkTarget = item.deepLinkTarget
        }
    }
    
    private func insertTipsOfTheDay(_ tips: [SeedTip]) {
        for tip in tips {
            let entity = TipOfTheDay(context: context)
            entity.id = UUID(uuidString: tip.id) ?? UUID()
            entity.title = tip.title
            entity.body = tip.body
            entity.iconName = tip.iconName
            entity.sortOrder = Int16(tip.sortOrder)
        }
    }
    
    private func encodeJSON<T: Encodable>(_ value: T) -> String? {
        guard let data = try? JSONEncoder().encode(value) else { return nil }
        return String(data: data, encoding: .utf8)
    }
}
