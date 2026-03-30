//
//  HomeView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/27/26.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = ProductsViewModel()
    @Environment(CartViewModel.self) var cartViewModel
    
    var body: some View {
        NavigationStack{
            ScrollView(.vertical){
                // The banner
                Image("banner")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 200)
                    .clipped()
                
                HomeViewProductHList(title: "Featured", products: viewModel.featuredProducts)
                
                HomeViewProductHList(title: "Highly Rated", products: viewModel.highRatedProducts)
                
                NavigationLink {
                    AllProductsView(products: viewModel.products)
                } label: {
                    Text("See Full Category")
                        .modifier(PrimaryButtonModifier())
                }
                .padding(.top)
                
                
            }
            .navigationTitle("Ecommerce App")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem{
                    NavigationLink{
                        CartView()
                    } label:{
                        Image(systemName: "cart.fill")
                            .blueBadge(count: cartViewModel.quantityNumber)
                            
                    }
                }
            }
            
        }
    }
}

#Preview {
    HomeView()
        .environment(FavoritesViewModel())
        .environment(CartViewModel())
}
