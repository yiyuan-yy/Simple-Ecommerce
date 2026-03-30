//
//  ContentView.swift
//  Ecommerce
//
//

import SwiftUI

struct ContentTabView: View {
    @State var favoritesViewModel = FavoritesViewModel()
    @State var cartViewModel = CartViewModel()
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView()
                    .environment(favoritesViewModel)
                    .environment(cartViewModel)
            }
            
            Tab("Cart", systemImage: "cart.fill") {
                CartView()
                    .environment(cartViewModel)
                
            }
            Tab("Favorites", systemImage: "heart.fill") {
                FavoritesView()
                    .environment(favoritesViewModel)
                    .environment(cartViewModel)
            }
            
        }
    }
}

#Preview {
    ContentTabView()
}
