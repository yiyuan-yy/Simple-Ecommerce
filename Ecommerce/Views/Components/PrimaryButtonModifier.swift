//
//  ButtonModifer.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//

import SwiftUI

struct PrimaryButtonModifier: ViewModifier{
    var  colour: Color = .blue
    
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.white)
            .font(.system(size: 18, weight: .bold))
            .padding()
            .frame(maxWidth: .infinity)
            .background(colour)
            .background(in: RoundedRectangle(cornerRadius: 15))
            .padding(.horizontal)
    }
}
