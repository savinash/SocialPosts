//
//  PostViewModel.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation


@Observable
class PostViewModel {
    private var postService: any PostServiceProtocol
    private(set) var post: Post?

    init(postService: any PostServiceProtocol, post: Post? = nil) {
        self.postService = postService
        self.post = post
    }
    
    func loadPost() {
        post = postService.fetchPost()
    }
}
