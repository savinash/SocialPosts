//
//  PostDetailViewModel.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 27/12/2026.
//

import Foundation

@MainActor
@Observable
final class PostDetailViewModel {
    
    private let postService: any PostServiceProtocol
    let post: Post
    
    private(set) var author: User?
    private(set) var comments: [Comment] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    private var hasLoaded = false
    
    init(post: Post, postService: any PostServiceProtocol) {
        self.post = post
        self.postService = postService
    }
    
    // MARK: - Fetch Post Details
    func fetchPostDetails() async {
        guard !isLoading, !hasLoaded else { return }
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do {
            async let fetchedAuthor: User = postService.get(url: APIEndpoint.user(id: post.userId))
            async let fetchedComments: [Comment] = postService.get(url: APIEndpoint.comments(postId: post.id))
            let (author, comments) = try await (fetchedAuthor,fetchedComments)
            
            try Task.checkCancellation()
            
            self.author = author
            self.comments = comments
            
            hasLoaded = true
            
        } catch is CancellationError {
            // Request cancelled
        } catch let error as URLError where error.code == .cancelled {
            // URLSession request cancelled.
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
