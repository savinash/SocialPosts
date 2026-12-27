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
    
    // MARK: - Pagination Properties
    private(set) var currentPage = 1
    private(set) var hasMorePosts = true
    private let pageSize = 20
    
    init(postService: any PostServiceProtocol) {
        self.postService = postService
    }
    
    // MARK: - Fetch Posts
    func fetchPosts() async {
        
        guard !isLoading, hasMorePosts else { return }
        
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do {
            // posts = try await postService.get(url: APIEndpoint.posts)
            let url = try APIEndpoint.paginatedPosts(page: currentPage, limit: pageSize)
            
            let newPosts: [Post] = try await postService.get(url: url)
            try Task.checkCancellation()
            
            // Prevent duplicate posts
            let existingIDs = Set(posts.map(\.id))
            
            let uniquePosts = newPosts.filter {
                !existingIDs.contains($0.id)
            }
            
            posts.append(contentsOf: uniquePosts)
            
            // Check whether we reached the last page
            if newPosts.count < pageSize {
                hasMorePosts = false
            } else {
                currentPage += 1
            }
        } catch is CancellationError {
            // Request was cancelled.
        } catch let error as URLError where error.code == .cancelled {
            // URLSession request was cancelled.
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Load Next Page
    func loadMoreIfNeeded(currentPost: Post) async {
        
        guard !isLoading, hasMorePosts, errorMessage == nil else { return }
        
        guard currentPost.id == posts.last?.id else {
            return
        }
        
        /**
        for better user experience, load the next posts till we have 5 more to scroll
         let threshold = max(posts.count - 5, 0)
         
         guard let currentIndex = posts.firstIndex( where: { $0.id == currentPost.id }), currentIndex >= threshold else {
         return
         }
         */

        await fetchPosts()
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
