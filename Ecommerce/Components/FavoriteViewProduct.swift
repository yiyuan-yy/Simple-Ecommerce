//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct FavoriteViewProduct: View {
    var product: Product
    @Environment(FavoriteProductsManager.self) private var favoritesManager
    
    var body: some View {
        HStack(alignment: .center){
            Image(product.image)
                .resizable()
                .aspectRatio(1,contentMode: .fill)
                .frame(width: 150, height: 150)
            
            VStack(alignment: .leading, spacing: 15){
                Text(product.title)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .font(.system(size: 19, weight: .semibold))
                HStack {
                    Text(product.displayPrice)
                        .foregroundStyle(.primary)
                        .font(.system(size: 18))
                    
                    Spacer()
                    
                    Image(systemName: "star.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.yellow)
                    Text(product.displayRating)
                        .font(.system(size: 18))
                        .foregroundStyle(.primary)
                }
                
                Text(product.description)
                    .lineLimit(2)
                
                Spacer()
            }
            .padding()
            
            Button{
                favoritesManager.toogleFavorite(product)
            } label: {
                Image(systemName: favoritesManager.getLabel(product))
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.blue)
            }
            .buttonStyle(.borderless)
            
            
        }
        .frame(height: 150)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(.shadowGray, lineWidth: 1)
        )
        
    }
}

#Preview {
    let mock = ProductsClient.fetchProducts()[0]

    FavoriteViewProduct(product: mock)
        .environment(FavoriteProductsManager())

    
}
