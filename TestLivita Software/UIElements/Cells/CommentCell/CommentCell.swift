//
//  CommentCell.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct CommentCell: View {
    var model: Comment
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(model.email)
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
        CommentCell(model: Comment(postId: 1, id: 1, name: "id labore ex et quam laborum", email: "Eliseo@gardner.biz", body: "laudantium enim quasi est quidem magnam voluptate ipsam eos\ntempora quo necessitatibus\ndolor quam autem quasi\nreiciendis et nam sapiente accusantium"))
    }
}


