//
//  ContentView.swift
//  Ecommerce
//
//

import SwiftUI

struct ContentTabView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView()
            }
            Tab("Cart", systemImage: "cart.fill") {
                CartView()
            }
            Tab("Favorites", systemImage: "heart.fill") {
                FavoritesView()
            }
            
        }
    }
}

#Preview {
    ContentTabView()
}
