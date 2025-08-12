//
//  ActivityScreen.swift
//  instaUI
//
//  Created by Chandrikadevi S on 12/08/25.
//
import SwiftUI

struct ActivityScreen: View {
    var body: some View {
        List {
            ForEach(1...10, id: \.self) { index in
                HStack {
                    Circle()
                        .fill(Color.gray)
                        .frame(width: 40, height: 40)
                    Text("User \(index) liked your photo.")
                }
            }
        }
    }
}

struct ActivityScreen_Previews: PreviewProvider {
    static var previews: some View {
        ActivityScreen()
    }
}
