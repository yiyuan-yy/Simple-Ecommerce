//
//  GridRowView.swift
//  Ecommerce
//
//  Created by yiyuan hu on 3/28/26.
//
import SwiftUI


struct GridRowView<Content: View>: View {
    let rows: [GridItem] = [GridItem(.flexible())]
    
    @ViewBuilder var content: ()->Content
    
    var body: some View{
        ScrollView(.horizontal) {
            LazyHGrid(rows: rows){
                content()
            }
        }
    }
    
}
