// MethodDetailView.swift
// WaterSafe

import SwiftUI

struct MethodDetailView: View {
    let method: PurificationMethod
    @ObservedObject var viewModel: PurifyViewModel
    @State private var showingComingSoon = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header section
                headerSection
                
                Divider()
                
                // Effectiveness section
                effectivenessSection
                
                Divider()
                
                // What You Need section
                materialsSection
                
                Divider()
                
                // Step by Step section
                stepsSection
                
                Divider()
                
                // Limitations section
                limitationsSection
                
                // Warnings section (if present)
                if let warnings = method.warningsText, !warnings.isEmpty {
                    warningsSection(warnings)
                }
                
                // Altitude note (if present)
                if let altitudeNote = method.altitudeNoteText, !altitudeNote.isEmpty {
                    altitudeNoteSection(altitudeNote)
                }
                
                // Use This Method button
                useMethodButton
            }
            .padding()
        }
        .navigationTitle(method.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    viewModel.toggleFavorite(methodId: method.id)
                }) {
                    Image(systemName: viewModel.isFavorite(methodId: method.id) ? "heart.fill" : "heart")
                        .foregroundColor(viewModel.isFavorite(methodId: method.id) ? .red : .appBlue)
                }
                .accessibilityLabel(viewModel.isFavorite(methodId: method.id) ? "Remove from favorites" : "Add to favorites")
            }
        }
        .alert("Coming Soon", isPresented: $showingComingSoon) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("The water quality tracking feature will be available in a future update.")
        }
    }
    
    // MARK: - Header Section
    
    @ViewBuilder
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                methodIcon
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(method.name)
                        .font(.title2.bold())
                        .foregroundColor(.primaryText)
                    
                    EffectivenessBadgeView(level: method.effectivenessLevel)
                }
                
                Spacer()
            }
            
            Text(method.summary)
                .font(.body)
                .foregroundColor(.secondaryText)
        }
    }
    
    @ViewBuilder
    private var methodIcon: some View {
        let iconName = iconForMethod(method.name)
        
        ZStack {
            Circle()
                .fill(Color.appBlue.opacity(0.1))
                .frame(width: 60, height: 60)
            
            Image(systemName: iconName)
                .font(.title)
                .foregroundColor(.appBlue)
        }
        .accessibilityHidden(true)
    }
    
    // MARK: - Effectiveness Section
    
    @ViewBuilder
    private var effectivenessSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What It Removes")
                .font(.headline)
                .foregroundColor(.primaryText)
            
            let pathogens = method.removesPathogens
            
            VStack(spacing: 8) {
                PathogenRow(name: "Bacteria", isRemoved: pathogens["bacteria"] ?? false)
                PathogenRow(name: "Viruses", isRemoved: pathogens["viruses"] ?? false)
                PathogenRow(name: "Protozoa", isRemoved: pathogens["protozoa"] ?? false)
                PathogenRow(name: "Sediment", isRemoved: pathogens["sediment"] ?? false)
                PathogenRow(name: "Chemicals", isRemoved: pathogens["chemicals"] ?? false)
            }
        }
    }
    
    // MARK: - Materials Section
    
    @ViewBuilder
    private var materialsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What You Need")
                .font(.headline)
                .foregroundColor(.primaryText)
            
            ForEach(method.materials) { material in
                HStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.riskLow)
                    
                    Text(material.name)
                        .font(.body)
                        .foregroundColor(.primaryText)
                }
            }
        }
    }
    
    // MARK: - Steps Section
    
    @ViewBuilder
    private var stepsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Step by Step")
                .font(.headline)
                .foregroundColor(.primaryText)
            
            ForEach(method.steps) { step in
                MethodStepView(step: step)
            }
        }
    }
    
    // MARK: - Limitations Section
    
    @ViewBuilder
    private var limitationsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Limitations")
                .font(.headline)
                .foregroundColor(.primaryText)
            
            Text(method.limitationsText)
                .font(.body)
                .foregroundColor(.secondaryText)
        }
    }
    
    // MARK: - Warnings Section
    
    @ViewBuilder
    private func warningsSection(_ warnings: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.appOrange)
                
                Text("Warning")
                    .font(.headline)
                    .foregroundColor(.appOrange)
            }
            
            Text(warnings)
                .font(.body)
                .foregroundColor(.primaryText)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.appOrange.opacity(0.1))
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Warning: \(warnings)")
    }
    
    // MARK: - Altitude Note Section
    
    @ViewBuilder
    private func altitudeNoteSection(_ note: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "mountain.2.fill")
                    .foregroundColor(.appBlue)
                
                Text("Altitude Note")
                    .font(.headline)
                    .foregroundColor(.appBlue)
            }
            
            Text(note)
                .font(.body)
                .foregroundColor(.primaryText)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.appBlue.opacity(0.1))
        )
    }
    
    // MARK: - Use Method Button
    
    @ViewBuilder
    private var useMethodButton: some View {
        Button(action: {
            showingComingSoon = true
        }) {
            HStack {
                Image(systemName: "checkmark.circle.fill")
                Text("Use This Method Today")
                    .fontWeight(.semibold)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.appBlue)
            .cornerRadius(12)
        }
        .padding(.top, 8)
        .accessibilityHint("Log that you used this method today")
    }
    
    // MARK: - Helpers
    
    private func iconForMethod(_ name: String) -> String {
        switch name.lowercased() {
        case let n where n.contains("boil"):
            return "flame.fill"
        case let n where n.contains("solar"):
            return "sun.max.fill"
        case let n where n.contains("chlorine"):
            return "pills.fill"
        case let n where n.contains("iodine"):
            return "drop.fill"
        case let n where n.contains("cloth"):
            return "rectangle.split.3x1.fill"
        case let n where n.contains("ceramic"):
            return "cylinder.fill"
        default:
            return "drop.fill"
        }
    }
}

// MARK: - Pathogen Row

struct PathogenRow: View {
    let name: String
    let isRemoved: Bool
    
    var body: some View {
        HStack {
            Image(systemName: isRemoved ? "checkmark.circle.fill" : "xmark.circle.fill")
                .foregroundColor(isRemoved ? .riskLow : .riskHigh)
            
            Text(name)
                .font(.body)
                .foregroundColor(.primaryText)
            
            Spacer()
            
            Text(isRemoved ? "Removed" : "Not Removed")
                .font(.caption)
                .foregroundColor(isRemoved ? .riskLow : .riskHigh)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(name): \(isRemoved ? "Removed" : "Not removed")")
    }
}

#Preview {
    NavigationStack {
        MethodDetailView(
            method: PreviewMocks.boilingMethod,
            viewModel: PurifyViewModel()
        )
    }
    .environment(\.managedObjectContext, PersistenceController.shared.viewContext)
}
