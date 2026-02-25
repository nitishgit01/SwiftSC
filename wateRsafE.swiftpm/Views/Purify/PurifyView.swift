// PurifyView.swift
// WaterSafe

import SwiftUI

struct PurifyView: View {
    @StateObject private var viewModel = PurifyViewModel()
    
    var body: some View {
        NavigationStack {
            MethodListView(viewModel: viewModel)
                .navigationTitle("Purification Methods")
        }
        .onAppear {
            viewModel.loadMethods()
        }
    }
}

#Preview {
    PurifyView()
        .environment(\.managedObjectContext, PersistenceController.shared.viewContext)
}
