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
        GridColumnsView{
            ForEach(products){product in
                NavigationLink{
                    ProductDetailView(product: product)
                } label: {
                    ProductCardView(product: product)
                }
            }
        }
//        .padding(.leading,30)
    }
}

#Preview {
    AllProductsView(products: ProductsClient.fetchProducts())
}
