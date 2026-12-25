//
//  PostServiceProtocol.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

protocol PostServiceProtocol {
    func fetchPosts() async throws -> [Post]
}
