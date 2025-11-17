//
//  MainTabView.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 15/11/25.
//

import SwiftUI

enum TabBar {
    case watchList
    case orders
    case portfolio
    case funds
    case invest
}

struct MainTabView: View {
    @State private var selectedTab: TabBar = .portfolio
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            Text("You have selected WatchList")
                .tabItem {
                    Label("Watchlist", systemImage: "list.bullet")
                }
                .tag(TabBar.watchList)
            
            Text("You have selected Orders")
                .tabItem {
                    Label("Orders", systemImage: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                }
                .tag(TabBar.orders)
            
            PortFolioView()
                .tabItem {
                    Label("Portflio", systemImage: "handbag")
                }
                .tag(TabBar.portfolio)
            
            Text("You have selected Funds")
                .tabItem {
                    Label("Funds", systemImage: "indianrupeesign")
                }
                .tag(TabBar.funds)
            
            Text("You have selected Invest")
                .tabItem {
                    Label("Invest", systemImage: "percent")
                }
                .tag(TabBar.invest)
        }
    }
}

#Preview {
    MainTabView()
}
