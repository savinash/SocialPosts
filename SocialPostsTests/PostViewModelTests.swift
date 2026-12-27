//
//  PostViewModelTests.swift
//  SocialPostsTests
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation
import Testing
import Combine
@testable import SocialPosts


@MainActor
struct PostViewModelTests {
    
    @Test
    func testFetchPostsSuccess() async throws {
        
        // Arrange
        let expectedPosts = [Post(id: 991, title: "Test Title", body: "Test Body")]
        let data = try JSONEncoder().encode(expectedPosts)
        let mockService = MockPostServiceTests(result: .success(data))
        let viewModel = PostViewModel(postService: mockService)
        
        // Act
        await viewModel.fetchPosts()
        
        
        let expectedURL = try APIEndpoint.paginatedPosts(page: 1, limit: 20)
        // Assert
        #expect(viewModel.posts == expectedPosts)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
        #expect(mockService.requestCallCount == 1)
        #expect(mockService.requestedURL == expectedURL)
//        #expect(mockService.requestedURL == APIEndpoint.posts) // before pagination
        #expect(mockService.requestedMethod == .get)
    }
    
    @Test
    func testFetchPostsFailure() async {
        
        // Arrange
        let error = URLError(.notConnectedToInternet)
        let mockService = MockPostServiceTests(result: .failure(error))
        let viewModel = PostViewModel(postService: mockService)
        
        // Act
        await viewModel.fetchPosts()
        
        // Assert
        #expect(viewModel.posts.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == error.localizedDescription)
    }
}
/*
@MainActor
struct PostViewModelTests {

    @Test
    func testInitialState() {

        let viewModel = PostViewModel(postService: PostService())

        #expect(viewModel.post == nil)
    }

    @Test
    func testLoadPost() {

        // Arrange
        let service = PostService()

        let viewModel = PostViewModel(postService: service)

        // Act
        viewModel.loadPost()

        // Assert
        #expect(viewModel.post != nil)
        #expect(viewModel.post?.id == 1)
        #expect(viewModel.post?.title == "Title 1")
        #expect(viewModel.post?.body == "Body 1")
    }
    
    @Test
    func testInitialPost() {

        let initialPost = Post(
            id: 10,
            title: "Initial Title",
            body: "Initial Body"
        )

        let viewModel = PostViewModel(
            postService: PostService(),
            post: initialPost
        )

        #expect(viewModel.post?.id == 10)
        #expect(viewModel.post?.title == "Initial Title")
        #expect(viewModel.post?.body == "Initial Body")
    }
    
    // Inject dependency
    // This verifies that your ViewModel actually uses the injected service rather than relying on hardcoded data.
    @Test
    func testInjectedDependency() {

        let viewModel = PostViewModel(
            postService: PostService()
        )

        viewModel.loadPost()

        #expect(viewModel.post?.id == 99)
        #expect(viewModel.post?.title == "Different Title")
        #expect(viewModel.post?.body == "Different Body")
    }
}
 
 */
