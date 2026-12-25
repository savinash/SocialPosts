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
        Form {
            if let post = viewModel.post {
                Text("ID: \(post.id)")
                Text("Title: \(post.title)")
                Text("Body: \(post.body)")
            }
        }
        .task {
            viewModel.loadPost()
        }
    }
}
add 
#if DEBUG
private struct PreviewPostService: PostServiceProtocol {

    func fetchPost() -> Post {
        Post(
            id: 1,
            title: "Preview Title",
            body: "Preview Body"
        )
    }
}

#Preview {
    ContentView(
        viewModel: PostViewModel(
            postService: PreviewPostService()
        )
    )
}

#endif
