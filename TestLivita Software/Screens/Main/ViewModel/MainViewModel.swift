//
//  MainViewModel.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

@MainActor
class MainViewModel: ObservableObject {

    @Published var posts: [Post] = []
    @Published var currentUser: User?

    private let appData = AppData.shared
    private let network = NetworkService.shared
    private let coordinator: Routing?
    
    init(coordinator: Routing? = nil) {
        self.coordinator = coordinator
        Task {
            await self.load()
        }
    }
    
    func load() async {
        let userId = appData.selectedUserId

        async let users = network.getAllUsers()
        async let posts = network.getPosts(by: userId)

        do {
            let allUsers = try await users
            self.posts = try await posts
            self.currentUser = allUsers.first { $0.id == userId }
        } catch {
            print(error)
        }
    }

    func selectUser(_ user: User) async {
        appData.setSelectedUser(id: user.id)
        await load()
    }
    
    func showComments(_ post: Post) {
        coordinator?.push(.showComments(postID: post.id))
    }
    
    func showAllUsers() {
        coordinator?.push(.showUsers)
    }
}
