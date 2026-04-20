//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct CartViewProduct: View {
    @Environment(CartManager.self) private var cartManager
    let product: Product
    
    var body: some View {
        HStack(alignment: .center){
            Image(product.image)
                .resizable()
                .aspectRatio(1, contentMode: .fill)
                .frame(width: 150, height: 150)
                
            
            VStack(alignment: .leading, spacing: 7){
                Text(product.title)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .font(.system(size: 19, weight: .semibold))
                    .padding(.bottom,1)
           
                Text(product.displayPrice)
                    .foregroundStyle(.primary)
                    .font(.system(size: 18))
                
                Stepper("Quantity \(cartManager.getQuantity(product))") {
                    cartManager.addQuantity(product)
                } onDecrement: {
                    cartManager.minusQuantity(product)
                }
           
            }
            
            Spacer()
            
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

    CartViewProduct(product: mock)
        .environment(CartManager())

    
}
