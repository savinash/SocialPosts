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
    private let postService: any PostServiceProtocol
    
    private(set) var posts: [Post] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    
    init(postService: any PostServiceProtocol) {
        self.postService = postService
    }
    
    // MARK: - Fetch Posts
    func fetchPosts() async {
        
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do {
            posts = try await postService.get(url: APIEndpoint.posts)
        } catch is CancellationError {
            // Request was cancelled.
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Create Post
    func createPost(_ newPost: Post) async {
        errorMessage = nil
        do {
            let post: Post = try await postService.post(url: APIEndpoint.posts, body: newPost)
            posts.append(post)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Update Post
    func updatePost(_ post: Post) async {
        errorMessage = nil
        do {
            let updatedPost: Post = try await postService.put(url: APIEndpoint.post(id: post.id), body: post)
            
            if let index = posts.firstIndex(where: { $0.id == updatedPost.id }) {
                posts[index] = updatedPost
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
