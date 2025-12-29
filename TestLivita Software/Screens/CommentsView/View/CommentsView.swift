//
//  CommentsView.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct CommentsView: View {
    @ObservedObject var viewModel: CommentsViewModel
    var body: some View {
        ZStack(alignment: .top) {
            Color.theme.color1D1D1D
                .ignoresSafeArea(.all)
            VStack(spacing: 20) {
                header
                cells
            }
        }
    }
}

#Preview {
    CommentsView(viewModel: CommentsViewModel(postId: 1))
}


extension CommentsView {
    private var header: some View {
        HStack {
            Button {
                viewModel.popBack()
            } label: {
                Image(systemName: "chevron.backward")
                    .foregroundStyle(Color.theme.colorFFFFFF)
                    .font(.sfRegular20)
            }
            Spacer()
            Text("Comments (\(viewModel.comments.count))")
                .foregroundStyle(Color.theme.colorFFFFFF)
                .font(.sfMedium16)
                .padding(.trailing, 15)
            Spacer()
        }
        .padding(.vertical, 20)
        .padding(.horizontal, 16)
        .background {
            Rectangle()
                .foregroundStyle(Color.theme.color0E0E0E)
                .ignoresSafeArea(.all)
        }
    }
}


extension CommentsView {
    private var cells: some View {
        VStack {
            if viewModel.comments.isEmpty {
                Spacer()
                ProgressView()
                    .tint(.white)
                Spacer()
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        ForEach(viewModel.comments, id: \.self) { item in
                            CommentCell(model: item)
                        }
                    }
                }
            }
        }
    }
}
