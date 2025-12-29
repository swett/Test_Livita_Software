//
//  PostCell.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct PostCell: View {
    var model: Post
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(model.title)
                .foregroundStyle(Color.theme.colorFFFFFF)
                .lineLimit(1)
                .font(.sfRegular17)
            Text(model.body)
                .lineLimit(2)
                .foregroundStyle(Color.theme.colorB9B9B9)
                .font(.sfRegular14)
            Rectangle()
                .frame(height: 2)
                .foregroundStyle(Color.theme.color101010)
        }
        .padding(.leading, 24)
        
    }
}

#Preview {
    ZStack {
        Color.theme.color1D1D1D
            .ignoresSafeArea(.all)
        PostCell(model: Post(userId: 1, id: 1, title: "sunt aut facere repellat provident occaecati excepturi optio reprehenderit", body: "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"))
    }
}
