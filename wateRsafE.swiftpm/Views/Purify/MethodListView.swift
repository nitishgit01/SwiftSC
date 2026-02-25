// MethodListView.swift
// WaterSafe

import SwiftUI

struct MethodListView: View {
    @ObservedObject var viewModel: PurifyViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            // Search bar
            SearchBar(text: $viewModel.searchText)
                .padding(.horizontal)
                .padding(.top, 8)
            
            // Filter segmented control
            Picker("Filter", selection: $viewModel.selectedFilter) {
                ForEach(PurifyViewModel.MethodFilter.allCases, id: \.self) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .padding(.vertical, 12)
            
            // Content
            if viewModel.selectedFilter == .byResource {
                groupedMethodsList
            } else {
                flatMethodsList
            }
        }
    }
    
    // MARK: - Flat List
    
    @ViewBuilder
    private var flatMethodsList: some View {
        if viewModel.displayedMethods.isEmpty {
            emptyState
        } else {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.displayedMethods, id: \.id) { method in
                        NavigationLink(value: method) {
                            MethodCardView(
                                method: method,
                                isFavorite: viewModel.isFavorite(methodId: method.id),
                                onFavoriteToggle: {
                                    viewModel.toggleFavorite(methodId: method.id)
                                }
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationDestination(for: PurificationMethod.self) { method in
                MethodDetailView(method: method, viewModel: viewModel)
            }
        }
    }
    
    // MARK: - Grouped List (By Resource)
    
    @ViewBuilder
    private var groupedMethodsList: some View {
        let grouped = viewModel.groupedMethods
        
        if grouped.isEmpty {
            emptyState
        } else {
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(grouped, id: \.tier) { group in
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeaderView(title: group.displayName)
                                .padding(.horizontal)
                            
                            ForEach(group.methods, id: \.id) { method in
                                NavigationLink(value: method) {
                                    MethodCardView(
                                        method: method,
                                        isFavorite: viewModel.isFavorite(methodId: method.id),
                                        onFavoriteToggle: {
                                            viewModel.toggleFavorite(methodId: method.id)
                                        }
                                    )
                                }
                                .buttonStyle(.plain)
                                .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.bottom, 20)
            }
            .navigationDestination(for: PurificationMethod.self) { method in
                MethodDetailView(method: method, viewModel: viewModel)
            }
        }
    }
    
    // MARK: - Empty State
    
    @ViewBuilder
    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            
            if viewModel.selectedFilter == .favorites {
                EmptyStateView(
                    icon: "heart",
                    title: "No Favorites Yet",
                    message: "Tap the heart icon on any purification method to add it to your favorites."
                )
            } else {
                EmptyStateView(
                    icon: "magnifyingglass",
                    title: "No Results",
                    message: "Try a different search term."
                )
            }
            
            Spacer()
        }
    }
}

// MARK: - Search Bar

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondaryText)
            
            TextField("Search methods...", text: $text)
                .textFieldStyle(.plain)
                .autocorrectionDisabled()
            
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondaryText)
                }
                .accessibilityLabel("Clear search")
            }
        }
        .padding(10)
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Search purification methods")
    }
}

#Preview {
    NavigationStack {
        MethodListView(viewModel: PurifyViewModel())
    }
    .environment(\.managedObjectContext, PersistenceController.shared.viewContext)
}
