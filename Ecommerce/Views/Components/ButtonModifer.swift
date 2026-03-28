//
//  ButtonModifer.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct ButtonModifer: ViewModifier{
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(.blue)
            .background(in: RoundedRectangle(cornerRadius: 15))
            .padding(.horizontal)
    }
}
