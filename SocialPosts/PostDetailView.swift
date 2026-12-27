//
//  PostDetailView.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 27/12/2026.
//

import SwiftUI

struct PostDetailView: View {
    let post: Post
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(post.title)
                    .font(.title2.bold())
                Text(post.body)
                    .font(.body)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle("Post Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#if DEBUG
extension Post {
    static let sample = Post(id: 991, title: "Test Title 1", body: "Test Body 1")
    static let sampleList = [sample, Post(id: 992, title: "Test Title 2", body: "Test Body 2")]
}
#endif

#Preview {
    PostDetailView(post: Post.sample)
}
