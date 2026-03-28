//
//  ContentView.swift
//  Ecommerce
//
//

import SwiftUI

struct ContentTabView: View {
    @State var favoritesViewModel = FavoritesViewModel()
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView()
                    .environment(favoritesViewModel)
            }
            
            Tab("Cart", systemImage: "cart.fill") {
                CartView()
                
            }
            Tab("Favorites", systemImage: "heart.fill") {
                FavoritesView()
                    .environment(favoritesViewModel)
            }
            
        }
    }
}

#Preview {
    ContentTabView()
}
