//
//  TabManager.swift
//  Ecommerce
//
//  Created by yiyuan hu on 4/25/26.
//
import Foundation

@Observable
class TabManager {
    var selectedTab: Int = 0
    
    func toCartTab(){
        selectedTab = 1
    }
}
