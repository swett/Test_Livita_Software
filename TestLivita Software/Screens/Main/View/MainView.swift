//
//  MainView.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct MainView: View {
    @ObservedObject var viewModel: MainViewModel
    var body: some View {
        ZStack(alignment: .top) {
            Color.theme.color1D1D1D
                .ignoresSafeArea(.all)
            VStack {
                header
                cells
            }
        }
        .onAppear {
            Task {
                await viewModel.load()
            }
        }
    }
}

#Preview {
    MainView(viewModel: MainViewModel())
}


extension MainView {
    private var header: some View {
        HStack {
            Spacer()
            Text("\(viewModel.currentUser?.name ?? "-")")
                .foregroundStyle(Color.theme.colorFFFFFF)
                .font(.sfMedium16)
                .padding(.leading, 25)
            Spacer()
            Button {
                viewModel.showAllUsers()
            } label: {
                Image("userIcon")
                    .resizable()
                    .frame(width: 26, height: 26)
            }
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


extension MainView {
    private var cells: some View {
        VStack {
            if viewModel.posts.isEmpty {
                Spacer()
                ProgressView()
                    .tint(.white)
                Spacer()
            } else {
                ScrollView(showsIndicators: false) {
                    VStack {
                        ForEach(viewModel.posts, id: \.self) { item in
                            PostCell(model: item)
                                .onTapGesture {
                                    viewModel.showComments(item)
                                }
                        }
                        Spacer(minLength: 120)
                    }
                }
            }
        }
    }
}
