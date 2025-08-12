//
//  ProfileScreen.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//

import SwiftUI

struct ProfileScreen: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                HStack(spacing: 16) {
                    AsyncImage(url: URL(string: "https://randomuser.me/api/portraits/women/44.jpg")) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())

                    Spacer()

                    HStack(spacing: 16) {
                        VStack {
                            Text("125").bold()
                            Text("Posts")
                        }
                        VStack {
                            Text("1.2K").bold()
                            Text("Followers")
                        }
                        VStack {
                            Text("567").bold()
                            Text("Following")
                        }
                    }
                }.padding(.horizontal)

                Text("Jane Doe\nDigital Creator\n📍 New York")
                    .padding(.horizontal)
                    .padding(.top, 4)

                HStack {
                    Button(action: {}) {
                        Text("Edit Profile")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                    }
                    Button(action: {}) {
                        Image(systemName: "chevron.down")
                            .padding(8)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                    }
                }.padding(.horizontal)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 2) {
                    ForEach(0..<30) { index in
                        AsyncImage(url: URL(string: "https://picsum.photos/200/200?random=\(index)")) { image in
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
}

struct ProfileScreen_Previews: PreviewProvider {
    static var previews: some View {
        ProfileScreen()
    }
}
