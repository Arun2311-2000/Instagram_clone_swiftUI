//
//  SearchScreen.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct SearchScreen: View {
    let images = (1...30).map { "https://picsum.photos/id/\($0)/200/200" }

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(images, id: \.self) { imageUrl in
                    AsyncImage(url: URL(string: imageUrl)) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(height: 120)
                    .clipped()
                }
            }
        }
    }
}


struct SearchScreen_Previews: PreviewProvider {
    static var previews: some View {
        SearchScreen()
    }
}
