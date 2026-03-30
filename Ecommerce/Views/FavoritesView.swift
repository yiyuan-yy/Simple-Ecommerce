//
//  FavoritesView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(FavoritesViewModel.self) private var favoritesViewModel
    
    var body: some View {
        NavigationStack {
            List(favoritesViewModel.favoriteProducts) {product in
                NavigationLink{
                    ProductDetailView(product: product)
                } label: {
                    FavoriteViewProduct(product: product)
                }
                .navigationLinkIndicatorVisibility(.hidden)
            }
            .listStyle(.inset)
            .listRowSeparator(.hidden)
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    FavoritesView()
        .environment(FavoritesViewModel())
}
