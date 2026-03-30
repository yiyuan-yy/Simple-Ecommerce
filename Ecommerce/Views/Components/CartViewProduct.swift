//
//  ItemCardView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct CartViewProduct: View {
    @Environment(CartViewModel.self) private var cartViewModel
    let product: Product
    
    var body: some View {
        HStack(alignment: .center){
            Image(product.image)
                .resizable()
                .aspectRatio(1, contentMode: .fill)
                .frame(width: 150, height: 150)
                
            
            VStack(alignment: .leading, spacing: 7){
                Text(product.title)
                    .foregroundStyle(.black)
                    .lineLimit(1)
                    .font(.system(size: 19, weight: .semibold))
           
                Text(product.displayPrice)
                    .foregroundStyle(.black)
                    .font(.system(size: 18))
       
                Text("Quantity \(cartViewModel.getQuantity(product))")
                    .font(.system(size: 18, weight: .semibold))

                HStack(alignment: .center) {
                    Button("", systemImage: "minus") {
                        cartViewModel.minusQuantity(product)
                    }
                    
                    
                    Text("|")
                        .foregroundStyle(.shadowGray)
                        
                    
                    Button("", systemImage: "plus") {
                        cartViewModel.addQuantity(product)
                    }
                }
                .buttonStyle(.borderless)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(.appleLightGray)
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .padding(.top,3)
           
            }
            .padding()
            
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
        .environment(CartViewModel())

    
}
