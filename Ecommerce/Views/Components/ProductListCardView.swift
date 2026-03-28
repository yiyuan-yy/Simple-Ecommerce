//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct ProductListCardView: View {
    var product: Product
    @Environment(FavoritesViewModel.self) private var favoritesViewModel
    
    var body: some View {
        HStack(alignment: .center){
            Image(product.image)
                .resizable()
                .aspectRatio(1,contentMode: .fill)
                .frame(height: 150)
            
            VStack(alignment: .leading, spacing: 15){
                Text(product.title)
                    .foregroundStyle(.black)
                    .lineLimit(1)
                    .font(.system(size: 19, weight: .semibold))
                HStack {
                    Text(product.displayPrice)
                        .foregroundStyle(.black)
                        .font(.system(size: 18))
                    
                    Spacer()
                    
                    Image(systemName: "star.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.yellow)
                    Text(product.displayRating)
                        .font(.system(size: 18))
                        .foregroundStyle(.black)
                }
                
                Text(product.description)
                    .lineLimit(2)
                
                Spacer()
            }
            .padding()
            
            Button{
                favoritesViewModel.toogleFavorite(product)
            } label: {
                Image(systemName: favoritesViewModel.getLabel(product))
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.blue)
            }
            .buttonStyle(.borderless)
            
            
        }
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(.shadowGray, lineWidth: 1)
        )
        .frame(height: 150)
        
    }
}

#Preview {
    let mock = ProductsClient.fetchProducts()[0]

    ProductListCardView(product: mock)
        .environment(FavoritesViewModel())

    
}
