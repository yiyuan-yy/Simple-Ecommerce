//
//  BlueBardge.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/30/26.
//

import SwiftUI

extension Image {
    
    func blueBadge(count: Int?, color: Color = .blue.opacity(1)) -> some View {
        ZStack(alignment: .topTrailing) {
            self
            
            if let count = count {
                Text("\(count)")
                    .font(.system(size: 10))
                    .foregroundColor(.white)
                    .padding(2)
                    .background(color)
                    .background(in: Circle())
                    .offset(x: 4, y: -7)
            }
        }
    }
}


