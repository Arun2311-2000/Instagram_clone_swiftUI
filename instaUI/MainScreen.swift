//
//  MainScreen.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct MainScreen: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            FeedScreen()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                }.tag(0)

            SearchScreen()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }.tag(1)

            AddPostScreen()
                .tabItem {
                    Image(systemName: selectedTab == 2 ? "plus.app.fill" : "plus.app")
                }.tag(2)

            ActivityScreen()
                .tabItem {
                    Image(systemName: selectedTab == 3 ? "heart.fill" : "heart")
                }.tag(3)

            ProfileScreen()
                .tabItem {
                    Image(systemName: "person.crop.circle")
                }.tag(4)
        }
        .accentColor(.black)
    }
}

struct MainScreen_Previews: PreviewProvider {
    static var previews: some View {
        MainScreen()
    }
}
