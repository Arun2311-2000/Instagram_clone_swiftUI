//
//  StoryCircle.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct StoryCircle: View {
    let imageUrl: String
    let name: String

    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .stroke(LinearGradient(colors: [.pink, .orange], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 3)
                    .frame(width: 70, height: 70)
                AsyncImage(url: URL(string: imageUrl)) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .clipShape(Circle())
                .frame(width: 64, height: 64)
            }
            Text(name)
                .font(.caption)
                .lineLimit(1)
        }
    }
}

struct StoryCircle_Previews: PreviewProvider {
    static var previews: some View {
        StoryCircle(
            imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
            name: "Your Story"
        )
    }
}
