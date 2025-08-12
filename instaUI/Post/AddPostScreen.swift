//
//  AddPostScreen.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct AddPostScreen: View {
    var body: some View {
        VStack {
            Image(systemName: "plus.square")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(.gray)
                .padding()
            Text("Add a new post")
                .font(.headline)
        }
    }
}

struct AddPostScreen_Previews: PreviewProvider {
    static var previews: some View {
        AddPostScreen()
    }
}
