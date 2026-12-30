//
//  PostDetailView.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 27/12/2026.
//

import SwiftUI

struct PostDetailView: View {
    @State private var viewModel: PostDetailViewModel
    
    init(viewModel: PostDetailViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if let author = viewModel.author {
                    authorView(author)
                }
                
                postContentView
                
                Divider()
                
                if viewModel.isLoading {
                    
                    ProgressView("Loading details...")
                        .frame(maxWidth: .infinity)
                        .padding()
                    
                } else if let error = viewModel.errorMessage {
                    
                    errorView(error)
                    
                } else {
                    
                    commentsView
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Post Details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.fetchPostDetails()
        }
    }
    
    // MARK: - Author View
    
    private func authorView(_ author: User) -> some View {
        
        HStack(alignment: .center, spacing: 12) {
            
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            
            VStack(alignment: .leading, spacing: 4) {
                
                Text(author.name)
                    .font(.headline)
                
                Text("@\(author.username)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(author.email)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 12)
        )
    }
    
    // MARK: - Post Content
    
    private var postContentView: some View {
        
        VStack(alignment: .leading, spacing: 16) {
            
            Text(viewModel.post.title)
                .font(.title2.bold())
            
            Text(viewModel.post.body)
                .font(.body)
            
            Divider()
            
            Label(
                "\(viewModel.comments.count) Comments",
                systemImage: "bubble.left"
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 12)
        )
    }
    
    // MARK: - Comments Section
    
    private var commentsView: some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            Text("Comments (\(viewModel.comments.count))")
                .font(.title3.bold())
            
            if viewModel.comments.isEmpty {
                
                Text("No comments available.")
                    .foregroundStyle(.secondary)
                
            } else {
                
                ForEach(viewModel.comments) { comment in
                    commentRow(comment)
                }
            }
        }
    }
    
    // MARK: - Comment Row
    
    private func commentRow(_ comment: Comment) -> some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            HStack(alignment: .top, spacing: 10) {
                
                Image(systemName: "person.crop.circle")
                    .font(.system(size: 32))
                    .foregroundStyle(.secondary)
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    Text(comment.email)
                        .font(.subheadline.bold())
                    
                    Text(comment.name)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
            }
            
            Text(comment.body)
                .font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 12)
        )
    }
    
    // MARK: - Error View
    
    private func errorView(_ error: String) -> some View {
        
        VStack(spacing: 12) {
            
            Image(systemName: "exclamationmark.triangle")
                .font(.title2)
                .foregroundStyle(.orange)
            
            Text(error)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Button("Retry") {
                
                Task {
                    await viewModel.fetchPostDetails()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}

#Preview {
    //    PostDetailView(viewModel: PostDetailViewModel(post: Post.sample, postService: PostService()))
    let posts: [Post] = (try? JSONLoader.load("posts")) ?? []
    NavigationStack {
        if let post = posts.first {
            PostDetailView(viewModel: PostDetailViewModel(post: post, postService: PreviewPostService()))
        } else {
            Text("Unable to load preview data")
        }
    }
}
