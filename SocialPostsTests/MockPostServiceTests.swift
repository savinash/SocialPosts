//
//  MockPostServiceTests.swift
//  SocialPostsTests
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Testing
@testable import SocialPosts

struct MockPostServiceTests: PostServiceProtocol {
    
    func fetchPost() -> Post {
        Post(
            id: 99,
            title: "Different Title",
            body: "Different Body"
        )
    }
}

