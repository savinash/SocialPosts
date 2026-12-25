//
//  MockPostServiceTests.swift
//  SocialPostsTests
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Testing
@testable import SocialPosts

struct MockPostServiceTests: PostServiceProtocol {
    
    let mockPost: [Post]

    func fetchPosts() async throws -> [Post] {
        return mockPost
    }
}

