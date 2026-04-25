//
//  HomeView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/27/26.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = ProductsViewModel()
    @Environment(CartManager.self) var cartManager
    @Environment(TabManager.self) var tabManager
    
    var body: some View {
        NavigationStack{
            ScrollView(.vertical){
                // The banner
                Image("banner")
                    .bannerImageStyle()
                    .padding(.bottom,5)
                
                HomeViewProductHList(title: "Featured", products: viewModel.featuredProducts)
                
                HomeViewProductHList(title: "Highly Rated", products: viewModel.highRatedProducts)
                
                NavigationLink {
                    AllProductsView(products: viewModel.products)
                } label: {
                    Text("See Full Category")
                        .modifier(PrimaryButtonStyle())
                }
                .padding(.top)
                
            }
            .navigationTitle("Ecommerce App")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem{
                    Button{
                        tabManager.toCartTab()
                    } label:{
                        Image(systemName: "cart.fill")
                            .blueBadge(count: cartManager.sumedNumber)
                    }
                    
                }
            }
            
        }
    }
}

#Preview {
    HomeView()
        .environment(FavoriteProductsManager())
        .environment(CartManager())
}
