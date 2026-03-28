//
//  ProductDetail.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct ProductDetailView: View {
    var product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                Image(product.image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 300)
                    .clipped()
                    
                
                
                Text(product.title)
                    .font(.headline)
                    .padding(.horizontal)
                
                Text(product.description)
                    .padding(.horizontal)
                
                
                
                Button {
                    
                } label: {
                    Text("Add to Cart")
                        .modifier(ButtonModifer())
                }
                .padding(.top)
                
            }
            
        }
    }
}

#Preview {
    let mock = ProductsClient.fetchProducts()[0]
    ProductDetailView(product: mock)
}
