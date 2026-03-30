//
//  CartView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct CartView: View {
    @Environment(CartViewModel.self) var cartViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                List(Array(cartViewModel.cartProducts.keys), id: \.self) {product in
                    NavigationLink{
                        ProductDetailView(product: product)
                    } label: {
                        CartViewProduct(product: product)
                    }
                    .navigationLinkIndicatorVisibility(.hidden)
                }
                .listStyle(.inset)
                .listRowSeparator(.hidden)
                
                
                VStack{
                    HStack{
                        Text("Total: \(cartViewModel.quantityNumber ?? 0) Items")
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                        Text(String(cartViewModel.sumedPrice.formatted(.currency(code: "usd"))))
                            .font(.system(size: 18, weight: .bold))
                    }
                    .padding()
                    
                
                    
                    Button {
                        
                    } label: {
                        HStack {
                            Text("Check out with")
                            Image(systemName: "apple.logo")
                                .symbolRenderingMode(.palette)
                            Text("Pay ")
                        }
                        .modifier(PrimaryButtonModifier(colour: .black))
                       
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
        .environment(CartViewModel())
}
