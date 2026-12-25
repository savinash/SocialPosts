//
//  PostService.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

struct PostService: PostServiceProtocol {
    
    
    
    func fetchPost() -> Post {
        Post(id: 1, title: "Title 1", body: "Body 1")
    }
}
