//
//  BannerImageModifier.swift
//  Ecommerce
//
//  Created by yiyuan hu on 4/20/26.
//

import SwiftUI

extension Image {
    func bannerImageStyle(height: CGFloat = 250) -> some View {
        self
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: UIScreen.main.bounds.width,height: height)
            .clipped()
    }
}

