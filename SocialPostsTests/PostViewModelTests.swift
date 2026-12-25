//
//  PostViewModelTests.swift
//  SocialPostsTests
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Testing
@testable import SocialPosts

@MainActor
struct PostViewModelTests {

    @Test
    func testInitialState() {

        let viewModel = PostViewModel(postService: MockPostService())

        #expect(viewModel.post == nil)
    }

    @Test
    func testLoadPost() {

        // Arrange
        let service = MockPostService()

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
            postService: MockPostService(),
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
            postService: MockPostServiceTests()
        )

        viewModel.loadPost()

        #expect(viewModel.post?.id == 99)
        #expect(viewModel.post?.title == "Different Title")
        #expect(viewModel.post?.body == "Different Body")
    }
}
