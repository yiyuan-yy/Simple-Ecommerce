//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct HomeViewProduct: View {
    var product: Product
    @Environment(FavoritesViewModel.self) private var favoritesViewModel
    
    var body: some View {
        VStack(alignment: .leading){
            Image(product.image)
                .resizable()
                .aspectRatio(1,contentMode: .fill)
                .frame(width: 150, height: 150)
                .overlay{
                    Button{
                        favoritesViewModel.toogleFavorite(product)
                    } label: {
                        Image(systemName: favoritesViewModel.getLabel(product))
                            .font(.system(size: 20, weight: .semibold))
                    }
                    .offset(x: 55,y: -55)
                }
            
            Text(product.title)
                .foregroundStyle(.black)
                .lineLimit(1)
                .font(.system(size: 19, weight: .semibold))
                .padding(.horizontal)
            
            Text(product.displayPrice)
                .foregroundStyle(.black)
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

    HomeViewProduct(product: mock)
        .environment(FavoritesViewModel())

    
}
