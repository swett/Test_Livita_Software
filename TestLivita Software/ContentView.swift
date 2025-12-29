//
//  ContentView.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var router: AppRouter
    @StateObject private var mainViewModel: MainViewModel
    
    init() {
        let router = AppRouter()
        _router = StateObject(wrappedValue: router)
        _mainViewModel = StateObject(wrappedValue: MainViewModel(coordinator: router))
    }
    var body: some View {
       Group {
            switch router.currentFlow {
            case .launch:
                NavigationStack(path: $router.flowPath) {
                    PreloaderView(viewModel: PreloaderViewModel(coordinator: router))
                        .navigationDestination(for: FlowDestination.self) { _ in /*destinationView(for: $0)*/
                        }
                }

            case .main:
                NavigationStack(path: $router.flowPath) {
                    MainView(viewModel: mainViewModel)
                        .navigationDestination(for: FlowDestination.self) { destination in
                            destinationView(for: destination)
                        }
                }
            }
        }
    }
    
    @ViewBuilder
    private func destinationView(for destination: FlowDestination) -> some View {
        switch destination {
        case .showComments(postID: let id):
            CommentsView(viewModel: CommentsViewModel(coordinator: router, postId: id))
                .navigationBarBackButtonHidden()
        case .showUsers:
            UsersView(viewModel: UserViewModel(coordinator: router))
                .navigationBarBackButtonHidden()
        }
    }

}

#Preview {
    ContentView()
}
