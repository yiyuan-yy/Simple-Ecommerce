//
//  FavoriteViewModel.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//
import Foundation
import SwiftUI

@Observable
class FavoriteProductsManager {
    var favoriteProducts: [Product] = []
    
    func toogleFavorite(_ product: Product){
        isFavorite(product) ? deleteFavorite(product) : addFavorite(product)
    }
    
    private func addFavorite(_ product: Product){
        favoriteProducts.append(product)
    }
    
    private func deleteFavorite(_ product: Product){
        favoriteProducts.removeAll { $0.id == product.id
        }
    }
    
    private func isFavorite(_ product: Product) -> Bool{
        favoriteProducts.contains { $0.id == product.id }
    }
    
    func getLabel(_ product: Product) -> String{
        isFavorite(product) ? "heart.fill" : "heart"
    }
    
}
