//
//  GridRowView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//
import SwiftUI


struct ScrollHView<Content: View>: View {
    
    @ViewBuilder var content: ()->Content
    
    var body: some View{
        ScrollView(.horizontal,showsIndicators: false) {
            LazyHStack{
                content()
            }
        }
    }
    
}
