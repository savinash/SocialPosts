//
//  ContentView.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel: PostViewModel
    
    init(viewModel: PostViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        List(viewModel.posts) { post in
            VStack(alignment: .leading, spacing: 8) {
                Text(post.title)
                    .font(.headline)
                Text(post.body)
                    .font(.subheadline)
            }
        }
        .task {
            await viewModel.loadPost()
        }
    }
}

#if DEBUG
private struct PreviewPostService: PostServiceProtocol {
    func fetchPosts() -> [Post] {
        var posts: [Post] = []
        let post1 = Post( id: 1, title: "Preview Title1", body: "Preview Body1")
        let post2 = Post( id: 2, title: "Preview Title2", body: "Preview Body2")
        posts.append(post1)
        posts.append(post2)
        return posts
    }
}

#Preview {
    ContentView(
        viewModel: PostViewModel(postService: PreviewPostService()))
}

#endif
