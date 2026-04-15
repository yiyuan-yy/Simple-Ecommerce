//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct ProductCard: View {
    var product: Product
    @Environment(FavoriteProductsManager.self) private var favoritesManager
    
    var body: some View {
        VStack(alignment: .leading){
            Image(product.image)
                .resizable()
                .aspectRatio(1,contentMode: .fill)
                .frame(width: 150, height: 150)
                .overlay(alignment: .topTrailing){
                    Button{
                        favoritesManager.toogleFavorite(product)
                    } label: {
                        Image(systemName: favoritesManager.getLabel(product))
                            .font(.system(size: 20, weight: .semibold))
                    }
                    .padding(5)
                }
            
            Text(product.title)
                .foregroundStyle(.primaryDark)
                .lineLimit(1)
                .font(.system(size: 19, weight: .semibold))
                .padding(.horizontal)
            
            Text(product.displayPrice)
                .foregroundStyle(.primaryDark)
                .font(.system(size: 18))
                .padding(.horizontal)
                .padding(.vertical,1)
            
            HStack {
                Image(systemName: "star.fill")
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.yellow)
                Text(product.displayRating)
                    .font(.system(size: 18))
                    .foregroundStyle(.black)
            }
            .padding(.horizontal)
            .padding(.bottom,20)
        }
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(.shadowGray, lineWidth: 1)
        )
        .frame(width: 150)
        
    }
}

#Preview {
    let mock = ProductsClient.fetchProducts()[0]

    ProductCard(product: mock)
        .environment(FavoriteProductsManager())

    
}
