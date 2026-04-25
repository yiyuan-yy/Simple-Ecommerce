//
//  ContentView.swift
//  Ecommerce
//
//

import SwiftUI

struct ContentTabView: View {
    @State var favoriteManager = FavoriteProductsManager()
    @State var cartManager = CartManager()
    @State var tabManager = TabManager()
    
    var body: some View {
        TabView(selection: $tabManager.selectedTab) {
            
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            CartView()
                .tabItem {
                    Image(systemName: "cart.fill")
                    Text("Home")
                }
                .tag(1)
            
            FavoritesView()
                .tabItem {
                    Image(systemName: "heart.fill")
                    Text("Home")
                }
                .tag(2)
            
        }
        .environment(favoriteManager)
        .environment(cartManager)
        .environment(tabManager)
    }
}

#Preview {
    ContentTabView()
}
