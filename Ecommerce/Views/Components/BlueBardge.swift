//
//  BlueBardge.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/30/26.
//

import SwiftUI

extension View {
    func blueBadge(count: Int?, color: Color = .blue) -> some View {
        ZStack(alignment: .topTrailing) {
            self
            
            if let count = count {
                Text("\(count)")
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(6)
                    .background(color)
                    .clipShape(Circle())
                    .offset(x: 7, y: -8)
            }
        }
    }
}
