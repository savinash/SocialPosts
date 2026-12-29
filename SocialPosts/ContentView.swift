//
//  ContentView.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import SwiftUI
import Combine

struct ContentView: View {
    
    @State private var viewModel: PostViewModel
    @State private var showSettingsView = false
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    init(viewModel: PostViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.posts) { post in
                    NavigationLink(value: post) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(post.title)
                                .font(.headline)
                            Text(post.body)
                                .font(.subheadline)
                        }
                    }
                    .onAppear {
                        Task {
                            await viewModel.loadMoreIfNeeded(currentPost: post)
                        }
                    }
                }
                
                // Pagination loading indicator
                if viewModel.isLoading && !viewModel.posts.isEmpty {
                    HStack {
                        Spacer()
                        ProgressView()
                            .padding()
                        Spacer()
                    }
                    .listRowSeparator(.hidden)
                }
                
                // Error and retry
                if let error = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text(error)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Button("Retry") {
                            Task {
                                await viewModel.fetchPosts()
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                }
            }
            .navigationDestination(for: Post.self, destination: { post in
                PostDetailView(viewModel: PostDetailViewModel( post: post, postService: PostService()))
            })
            
            // Initial loading indicator
            .overlay {
                if viewModel.isLoading && viewModel.posts.isEmpty {
                    ProgressView("Loading posts...")
                }
            }
            
            .task {
                if viewModel.posts.isEmpty {
                    await viewModel.fetchPosts()
                }
            }
            .navigationTitle("Posts")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Settings", systemImage: "gear") {
                        showSettingsView = true
                    }
                }
            }
            .sheet(isPresented: $showSettingsView) {
                SettingsView()
            }
        }
        // For global mananagement for dark/light mode see .onChange in SocialPostApp file
        // .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

#if DEBUG
private struct PreviewPostService: PostServiceProtocol {
    func request<T>(url: String, method: HTTPMethod, body: Data?) async throws -> T where T : Decodable {
        let posts = [Post(id: 991, title: "Test Title 1", body: "Test Body 1"),
                     Post(id: 992, title: "Test Title 2", body: "Test Body 2")]
        let data = try JSONEncoder().encode(posts)
        return try JSONDecoder().decode(T.self, from: data)
    }
}

#Preview {
    ContentView(
//        viewModel: PostViewModel(postService: PostService()))
        viewModel: PostViewModel(postService: PreviewPostService()))
}

#endif

/**
 Is the simplified approach suitable for a senior iOS interview?
 Absolutely. You can explain your architectural decision like this:
 I implemented a generic networking service with a single protocol requirement and protocol extensions for HTTP operations. The ViewModel receives the networking dependency through initializer injection, allowing production, preview and test implementations to be substituted.

 I deliberately avoided introducing feature-specific service layers because the current application does not require additional business logic or data orchestration. Those layers can be introduced when the application grows.

 This demonstrates SOLID principles alongside KISS and YAGNI, rather than introducing abstractions simply to demonstrate design patterns.

 For your SocialPosts assignment, I recommend the simplified architecture using one generic service, one protocol, protocol extensions and async/await.

 The trade-off is that your ViewModel now knows about endpoints and HTTP operations. That is acceptable for an application of this size. The examples have not been compiled against your project's specific Swift 6 concurrency settings, so actor-isolation adjustments may be needed depending on your Xcode configuration.
 */
