//
//  CommentModel.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import Foundation

struct Comment: Codable, Identifiable, Hashable {
    let postId: Int
    let id: Int
    let name: String
    let email: String
    let body: String
}
