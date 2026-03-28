//
//  GridRowView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//
import SwiftUI


struct GridColumnsView<Content: View>: View {
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    @ViewBuilder var content: ()->Content
    
    var body: some View{
        ScrollView(.vertical) {
            LazyVGrid(columns: columns, spacing: 10){
                content()
            }
        }
    }
    
}
