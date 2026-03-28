//
//  HomeView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/27/26.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = ProductsViewModel()
    
    var body: some View {
        NavigationStack{
            ScrollView(.vertical){
                // The banner
                Image("banner")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 200)
                    .clipped()
                
                
                ProductsGridRowView(title: "Featured", products: viewModel.featuredProducts)
                
                
                
                ProductsGridRowView(title: "Highly Rated", products: viewModel.highRatedProducts)
                
                NavigationLink {
                    AllProductsView(products: viewModel.products)
                } label: {
                    Text("See Full Category")
                        .modifier(ButtonModifer())
                }
                .padding(.top)
                
                
            }
            .navigationTitle("Ecommerce App")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem{
                    Image(systemName: "cart.fill")
                }
            }
            
        }
    }
}

#Preview {
    HomeView()
}
