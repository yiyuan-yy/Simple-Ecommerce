//
//  ProductDetail.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct ProductDetailView: View {
    @Environment(CartManager.self) var cartManager
    @State private var showAlert: Bool = false
    var product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                Image(product.image)
                    .bannerImageStyle(height: 300)
                    
                    
                Group{
                    Text(product.title)
                        .font(.headline)
                        
                    Text(product.description)
                       
                }
                .padding(.horizontal)
                
                
                Button {
                    cartManager.addQuantity(product)
                    showAlert = true
                } label: {
                    Text("Add to Cart")
                        .modifier(PrimaryButtonStyle())
                }
                .padding(.top)
                
            }
            .alert("Added to Cart", isPresented: $showAlert){
            } message: {
                Text("You have added \(product.title) to your cart.")
            }
            
        }
    }
}

#Preview {
    let mock = ProductsClient.fetchProducts()[0]
    ProductDetailView(product: mock)
        .environment(CartManager())
}
