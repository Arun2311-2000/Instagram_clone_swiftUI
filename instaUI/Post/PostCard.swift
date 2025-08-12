//
//  PostCard.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct PostCard: View {
    let post: Post
    @State private var isLiked = false
    @State private var isSaved = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                AsyncImage(url: URL(string: post.avatar)) { image in
                    image.resizable()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(width: 32, height: 32)
                .clipShape(Circle())

                Text(post.username).fontWeight(.bold)
                Spacer()
                Image(systemName: "ellipsis")
            }.padding(.horizontal)

            AsyncImage(url: URL(string: post.image)) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Rectangle().fill(Color.gray.opacity(0.3))
            }
            .frame(maxWidth: .infinity)
            .aspectRatio(1, contentMode: .fit)

            HStack {
                Button(action: { isLiked.toggle() }) {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .foregroundColor(isLiked ? .red : .black)
                }
                Button(action: {}) {
                    Image(systemName: "message")
                }
                Button(action: {}) {
                    Image(systemName: "paperplane")
                }
                Spacer()
                Button(action: { isSaved.toggle() }) {
                    Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                }
            }.padding(.horizontal)

            Text("\(post.likes) likes").fontWeight(.bold).padding(.horizontal)

            HStack {
                Text(post.username).fontWeight(.bold)
                Text(post.caption)
            }.padding(.horizontal)

            Text("View all \(post.comments) comments").foregroundColor(.gray).padding(.horizontal)

            Text(post.time).font(.caption).foregroundColor(.gray).padding(.horizontal)
        }
    }
}

struct PostCard_Previews: PreviewProvider {
    static var previews: some View {
        PostCard(post: Post(
            username: "jane_doe",
            avatar: "https://randomuser.me/api/portraits/women/44.jpg",
            image: "https://picsum.photos/600/600?random=1",
            caption: "Enjoying the weekend! #weekend #fun",
            likes: 342,
            comments: 28,
            time: "2 hours ago"
        ))
    }
}
