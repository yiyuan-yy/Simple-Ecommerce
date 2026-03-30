//
//  GridItemView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct HomeViewProductHList: View {
    var title: String = ""
    var products: [Product]
    
    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 24, weight: .semibold))
            Spacer()
            
            NavigationLink("View All") {
                AllProductsView(products: products)
            }
        }
        .padding(.horizontal,10)
        .padding(.top, 10)
        
        
        GridHView{
            ForEach(products){product in
                NavigationLink{
                    ProductDetailView(product: product)
                } label: {
                    HomeViewProduct(product: product)
                }
            }
        }
        .padding(.leading,10)
    }

    
}

#Preview {
    HomeViewProductHList(products: ProductsClient.fetchProducts())
}
