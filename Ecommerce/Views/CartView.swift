//
//  CartView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct CartView: View {
    @Environment(CartManager.self) var cartManager
    
    var body: some View {
        NavigationStack {
            VStack {
                List(Array(cartManager.cartProducts.keys), id: \.self) {product in
                    NavigationLink{
                        ProductDetailView(product: product)
                    } label: {
                        CartViewProduct(product: product)
                    }
                    .navigationLinkIndicatorVisibility(.hidden)
                }
                .listRowSeparator(.hidden)
                .listStyle(.inset)
                
                
                
                VStack{
                    Divider()
                    
                    HStack{
                        Text("Total: \(cartManager.sumedNumber ?? 0) Items")
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                        Text(String(cartManager.sumedPrice.formatted(.currency(code: "usd"))))
                            .font(.system(size: 18, weight: .bold))
                    }
                    .foregroundStyle(.primary)
                    .padding()
                    
                    Button {
                        
                    } label: {
                        HStack {
                            Text("Check out with")
                            Image(systemName: "apple.logo")
                                .symbolRenderingMode(.palette)
                            Text("Pay ")
                        }
                        .modifier(PrimaryButtonStyle(colour: .primaryDark))
                       
                    }
                    
                    Color(.white.opacity(0))
                        .frame(maxHeight: 20)

                }
                
                
            }

        }
    }
    
}

#Preview {
    CartView()
        .environment(CartManager())
}
