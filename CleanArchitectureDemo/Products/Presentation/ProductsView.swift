//
//  ProductsView.swift
//  CleanArchitectureDemo
//
//  Created by AAIT on 22/11/2025.
//

import SwiftUI

struct ProductsListView: View {
    
    @StateObject var vm: ProductsViewModel

  
    var body: some View {
    
        switch vm.viewState {
            case .idle:
                
                Color.clear.onAppear { vm.loadProducts() }
            case .loading:
                ProgressView("Loading...")

            case .empty:
                Text("No products available")
                    .foregroundColor(.secondary)


            case .populated(let items):
                List(items) { item in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.title).font(.headline)
                        Text(item.subtitle).font(.subheadline)
                        Text(item.countText).font(.caption)
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        
}

