//
//  FavoriteViewModel.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//
import Foundation

@Observable
class FavoriteViewModel {
    var favoriteProducts: [Product] = []
    
    func addFavorite(_ product: Product){
        favoriteProducts.append(product)
    }
}
