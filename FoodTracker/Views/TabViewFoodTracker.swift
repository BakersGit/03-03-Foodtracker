//
//  TabViewFoodTracker.swift
//  FoodTracker
//
//  Created by Kai Becker on 11.09.24.
//

import SwiftUI

struct TabViewFoodTracker: View {
    //   init(){
    //       UITabBar.appearance().backgroundColor = UIColor.red
    var body: some View {
        
        TabView {
            EntryListView()
                .tabItem {
                    Label("Einträge", systemImage: "list.bullet")
                }
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "chart.pie")
                }
        }
    }
}
#Preview {
    TabViewFoodTracker()
}
