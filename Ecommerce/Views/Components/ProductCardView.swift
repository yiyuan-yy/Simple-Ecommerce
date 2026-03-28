//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct ProductCardView: View {
    var product: Product
    
    var body: some View {
        VStack(alignment: .leading){
            Image(product.image)
                .resizable()
                .aspectRatio(1,contentMode: .fill)
                .frame(width: 150)
                .overlay{
                    Button{
                        
                    } label: {
                        Image(systemName: "heart.fill")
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

    ProductCardView(product: mock)

    
}
