//
//  ContentView.swift
//  Ecommerce
//
//

import SwiftUI

struct ContentTabView: View {
    @State var favoriteManager = FavoriteProductsManager()
    @State var cartManager = CartManager()
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView()
                    .environment(favoriteManager)
                    .environment(cartManager)
            }
            
            Tab("Cart", systemImage: "cart.fill") {
                CartView()
                    .environment(cartManager)
                
            }
            Tab("Favorites", systemImage: "heart.fill") {
                FavoritesView()
                    .environment(favoriteManager)
                    .environment(cartManager)
            }
            
        }
    }
}

#Preview {
    ContentTabView()
}
