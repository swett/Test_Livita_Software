//
//  CommentsViewModel.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

@MainActor
class CommentsViewModel: ObservableObject {
    private let network = NetworkService.shared
    private let coordinator: Routing?
    @Published var comments: [Comment] = []
    let postId: Int
    init(coordinator: Routing? = nil, postId: Int) {
        self.coordinator = coordinator
        self.postId = postId
        Task {
            await self.load()
        }
    }
    
    
    func load() async {
        async let comments = network.getComments(for: postId)

        do {
            self.comments = try await comments
        } catch {
            print(error)
        }
    }
    
    
    func popBack() {
        coordinator?.popLast()
    }
}
