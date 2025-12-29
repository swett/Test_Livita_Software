//
//  UsersView.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct UsersView: View {
    @ObservedObject var viewModel: UserViewModel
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
    UsersView(viewModel: UserViewModel())
}


extension UsersView {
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
            Text("\(viewModel.currentUser?.name ?? "-")")
                .foregroundStyle(Color.theme.colorFFFFFF)
                .font(.sfMedium16)
                .padding(.trailing, 20)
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


extension UsersView {
    private var cells: some View {
        VStack {
            if viewModel.users.isEmpty {
                Spacer()
                ProgressView()
                    .tint(.white)
                Spacer()
                
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        ForEach(viewModel.users, id: \.self) { item in
                            UserCell(model: item)
                                .onTapGesture {
                                    Task {
                                       await viewModel.selectUser(item)
                                    }
                                }
                        }
                    }
                }
            }
        }
    }
}
