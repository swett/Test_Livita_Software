//
//  UserViewModel.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

@MainActor
class UserViewModel: ObservableObject {
    private let coordinator: Routing?
    @Published var users: [User] = []
    @Published var currentUser: User?
    private var networkService: NetworkService = NetworkService.shared
    private let appData = AppData.shared
    init(coordinator: Routing? = nil) {
        self.coordinator = coordinator
        Task {
            await self.load()
        }
    }
    
    func load() async {
        let userId = appData.selectedUserId

        async let users = networkService.getAllUsers()
        do {
            let allUsers = try await users
            self.users = allUsers
            self.currentUser = allUsers.first { $0.id == userId }
        } catch {
            print(error)
        }
    }
    
    
    func popBack() {
        coordinator?.popLast()
    }
    
    func selectUser(_ user: User) async {
        appData.setSelectedUser(id: user.id)
        await load()
    }
}

