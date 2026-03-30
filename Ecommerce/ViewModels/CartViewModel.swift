//
//  FavoriteViewModel.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//
import Foundation
import SwiftUI

@Observable
class CartViewModel {
    var cartProducts: [Product: Int] = [
        ProductsClient.fetchProducts()[0]: 1,
        ProductsClient.fetchProducts()[1]: 2,
        ProductsClient.fetchProducts()[2]: 3,
        ProductsClient.fetchProducts()[3]: 4,
        ProductsClient.fetchProducts()[4]: 5,
    ]
    
    
    
    var quantityNumber: Int? {
       let count =  cartProducts.values.reduce(0,+)
       return (count > 0) ? count : nil
        
    }
    
    var sumedPrice: Double {
        Double(cartProducts.reduce(0) { partialResult, product in
            partialResult + product.key.price*product.value
        })
    }
    
    func addQuantity(_ product: Product) {
        cartProducts[product, default: 0] += 1
    }
    
    func minusQuantity(_ product: Product) {
        guard let current = cartProducts[product] else { return }
        
        if current > 1 {
            cartProducts[product] = current - 1
        } else {
            cartProducts.removeValue(forKey: product)
        }
    }
    
    func getQuantity(_ product: Product)-> Int{
        cartProducts[product] ?? 0
    }
}
