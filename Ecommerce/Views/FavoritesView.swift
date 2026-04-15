//
//  FavoritesView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(FavoriteProductsManager.self) private var favoritesManager
    
    var body: some View {
        NavigationStack {
            List(favoritesManager.favoriteProducts) {product in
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
        .environment(FavoriteProductsManager())
}
