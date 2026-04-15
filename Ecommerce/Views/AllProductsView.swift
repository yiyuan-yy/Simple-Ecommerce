//
//  AllProductsView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct AllProductsView: View {
    var products: [Product]
    
    var body: some View {
        TwoColumnsGrid{
            ForEach(products){product in
                NavigationLink{
                    ProductDetailView(product: product)
                } label: {
                    ProductCard(product: product)
                }
            }
        }
    }
}

#Preview {
    AllProductsView(products: ProductsClient.fetchProducts())
}
