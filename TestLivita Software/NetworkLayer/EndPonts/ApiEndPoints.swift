//
//  ApiEndPoints.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

enum APIEndpoint {
    static let baseURL = "https://jsonplaceholder.typicode.com"

    case users
    case posts
    case postsByUser(Int)
    case commentsByPost(Int)

    var url: URL {
        switch self {
        case .users:
            return URL(string: "\(Self.baseURL)/users")!

        case .posts:
            return URL(string: "\(Self.baseURL)/posts")!

        case .postsByUser(let userId):
            return URL(string: "\(Self.baseURL)/posts?userId=\(userId)")!

        case .commentsByPost(let postId):
            return URL(string: "\(Self.baseURL)/comments?postId=\(postId)")!
        }
    }
}
