//
//  FeedScreen.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct FeedScreen: View {
    let stories = [
        "https://randomuser.me/api/portraits/women/44.jpg",
        "https://randomuser.me/api/portraits/men/42.jpg",
        "https://randomuser.me/api/portraits/women/68.jpg",
        "https://randomuser.me/api/portraits/men/22.jpg",
        "https://randomuser.me/api/portraits/women/33.jpg",
        "https://randomuser.me/api/portraits/men/11.jpg"
    ]

    let posts: [Post] = [
        Post(username: "jane_doe", avatar: "https://randomuser.me/api/portraits/women/44.jpg", image: "https://picsum.photos/600/600?random=1", caption: "Enjoying the weekend! #weekend #fun", likes: 342, comments: 28, time: "2 hours ago"),
        Post(username: "john_smith", avatar: "https://randomuser.me/api/portraits/men/42.jpg", image: "https://picsum.photos/600/600?random=2", caption: "Beautiful sunset today 🌅", likes: 512, comments: 42, time: "5 hours ago")
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(0..<stories.count, id: \..self) { index in
                            StoryCircle(imageUrl: stories[index], name: index == 0 ? "Your Story" : "User \(index)")
                        }
                    }.padding(.horizontal)
                }.padding(.vertical, 8)

                VStack(spacing: 0) {
                    ForEach(posts) { post in
                        PostCard(post: post)
                    }
                }
            }
            .navigationTitle("Instagram")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "paperplane")
                }
            }
        }
    }
}

struct FeedScreen_Previews: PreviewProvider {
    static var previews: some View {
        FeedScreen()
    }
}
