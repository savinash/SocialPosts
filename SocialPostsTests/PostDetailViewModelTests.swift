//
//  PostDetailViewModelTests.swift
//  SocialPostsTests
//
//  Created by Vishakha Gaikwad on 30/12/2026.
//

import Foundation
import Testing
import Combine
@testable import SocialPosts

@MainActor
struct PostDetailViewModelTests {
    
    // MARK: - Test Data
    private let post = Post(
        userId: 7,
        id: 991,
        title: "Test Title",
        body: "Test Body"
    )
    
    private let expectedAuthor = User(
        id: 7,
        name: "Test Author",
        username: "testUser",
        email: "author@example.com",
        phone: "123456789",
        website: "example.com"
    )
    
    private let expectedComments = [
        Comment(
            postId: 991,
            id: 1,
            name: "First Comment",
            email: "john@example.com",
            body: "This is the first comment."
        ),
        Comment(
            postId: 991,
            id: 2,
            name: "Second Comment",
            email: "sarah@example.com",
            body: "This is the second comment."
        )
    ]
    
    // MARK: - Initial State
    @Test
    func testInitialState() {
        
        // Arrange
        let mockService = MockPostServiceTests(result: .failure(URLError(.unknown)))
        
        // Act
        let viewModel = PostDetailViewModel(post: post, postService: mockService)
        
        // Assert
        #expect(viewModel.post == post)
        #expect(viewModel.author == nil)
        #expect(viewModel.comments.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
        #expect(mockService.requestCallCount == 0)
    }
    
    // MARK: - Fetch Post Details Success
    @Test
    func testFetchPostDetailsSuccess() async throws {
        // Arrange
        let authorData = try JSONEncoder().encode(expectedAuthor)
        let commentsData = try JSONEncoder().encode(expectedComments)
        let authorURL = APIEndpoint.user(id: post.userId)
        let commentsURL = APIEndpoint.comments(postId: post.id)
        
        let mockService = MockPostServiceTests(
            responses: [
                authorURL: .success(authorData),
                commentsURL: .success(commentsData)
            ]
        )
        
        let viewModel = PostDetailViewModel(post: post, postService: mockService)
        
        // Act
        await viewModel.fetchPostDetails()
        
        // Assert
        #expect(viewModel.post == post)
        #expect(viewModel.author == expectedAuthor)
        #expect(viewModel.comments == expectedComments)
        #expect(viewModel.comments.count == 2)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
        #expect(mockService.requestCallCount == 2)
        #expect(mockService.requestedURLs.contains(authorURL))
        #expect(mockService.requestedURLs.contains(commentsURL))
        #expect(mockService.requestedMethod == .get)
    }
    
    // MARK: - Fetch Post Details Failure
    @Test
    func testFetchPostDetailsFailure() async {
        // Arrange
        let error = URLError(.notConnectedToInternet)
        let mockService = MockPostServiceTests(result: .failure(error))
        let viewModel = PostDetailViewModel(post: post, postService: mockService)
        
        // Act
        await viewModel.fetchPostDetails()
        // Assert
        #expect(viewModel.post == post)
        #expect(viewModel.author == nil)
        #expect(viewModel.comments.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == error.localizedDescription)
    }
    
    // MARK: - Empty Comments
    @Test
    func testFetchPostDetailsWithEmptyComments() async throws {
        // Arrange
        let authorData = try JSONEncoder().encode(expectedAuthor)
        let emptyComments: [SocialPosts.Comment] = []
        let commentsData = try JSONEncoder().encode(emptyComments)
        let authorURL = APIEndpoint.user(id: post.userId)
        let commentsURL = APIEndpoint.comments(postId: post.id)
        
        let mockService = MockPostServiceTests(
            responses: [
                authorURL: .success(authorData),
                commentsURL: .success(commentsData)
            ]
        )
        
        let viewModel = PostDetailViewModel(post: post, postService: mockService)
        
        // Act
        await viewModel.fetchPostDetails()
        // Assert
        #expect(viewModel.author == expectedAuthor)
        #expect(viewModel.comments.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
        #expect(mockService.requestCallCount == 2)
    }
    
    // MARK: - Decoding Failure
    
    @Test
    func testFetchPostDetailsDecodingFailure() async {
        
        // Arrange
        let invalidData = Data("Invalid JSON".utf8)
        let mockService = MockPostServiceTests(result: .success(invalidData))
        let viewModel = PostDetailViewModel(post: post, postService: mockService)
        
        // Act
        await viewModel.fetchPostDetails()
        
        // Assert
        #expect(viewModel.author == nil)
        #expect(viewModel.comments.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage != nil)
    }
}
