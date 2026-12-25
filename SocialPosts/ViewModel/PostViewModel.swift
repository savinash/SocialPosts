//
//  PostViewModel.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

@MainActor
@Observable
class PostViewModel {
    private var postService: any PostServiceProtocol
    private(set) var posts: [Post] = []

    init(postService: any PostServiceProtocol) {
        self.postService = postService
    }
    
    func loadPost() async {
        do {
            posts = try await postService.fetchPosts()
        } catch {
            print( error.localizedDescription)
        }
    }
}
