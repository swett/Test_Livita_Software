//
//  AppData.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

enum AppKeys {
    static let selectedUserId = "selectedUserId"
}

@MainActor
final class AppData: ObservableObject {

    static let shared = AppData()
    private init() {
        loadSelectedUser()
    }

    @Published private(set) var selectedUserId: Int = 1

    func setSelectedUser(id: Int) {
        selectedUserId = id
        UserDefaults.standard.set(id, forKey: AppKeys.selectedUserId)
    }

    private func loadSelectedUser() {
        let storedId = UserDefaults.standard.integer(forKey: AppKeys.selectedUserId)
        selectedUserId = storedId == 0 ? 1 : storedId
    }
}
