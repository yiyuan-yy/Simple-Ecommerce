//
//  ProductsViewModel.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import Foundation

@Observable
class ProductsViewModel {
    var products: [Product] = ProductsClient.fetchProducts()
    
    var featuredProducts: [Product] {
        products.filter({ $0.isFeatured })
    }
    
    var highRatedProducts: [Product]{
        products.filter({$0.rating >= 4.5})
    }
    
}
