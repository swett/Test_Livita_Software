//
//  NetworkLayer.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

final class NetworkService {

    static let shared = NetworkService()
    private init() {}

    private let session = URLSession.shared

    private func request<T: Decodable>(
        _ endpoint: APIEndpoint,
        type: T.Type
    ) async throws -> T {

        let (data, response) = try await session.data(from: endpoint.url)

        guard let http = response as? HTTPURLResponse,
              200..<300 ~= http.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}


extension NetworkService {

    func getAllUsers() async throws -> [User] {
        try await request(.users, type: [User].self)
    }

    func getAllPosts() async throws -> [Post] {
        try await request(.posts, type: [Post].self)
    }

    func getPosts(by userId: Int) async throws -> [Post] {
        try await request(.postsByUser(userId), type: [Post].self)
    }

    func getComments(for postId: Int) async throws -> [Comment] {
        try await request(.commentsByPost(postId), type: [Comment].self)
    }
}
