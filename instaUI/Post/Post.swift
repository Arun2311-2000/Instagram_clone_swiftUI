//
//  Post.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//

import SwiftUI

struct Post: Identifiable {
    let id = UUID()
    let username: String
    let avatar: String
    let image: String
    let caption: String
    let likes: Int
    let comments: Int
    let time: String
}
