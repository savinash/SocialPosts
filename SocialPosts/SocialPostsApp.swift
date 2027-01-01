//
//  SocialPostsApp.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import SwiftUI

@main
struct SocialPostsApp: App {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var showSplash = true
    var body: some Scene {
        WindowGroup {
            Group {
                if showSplash {
                    SplashView()
                } else {
                    ContentView(viewModel: PostViewModel(postService: PostService()))
                }
            }
            .task {
                do {
                    try await Task.sleep(for: .seconds(1.5))
                    withAnimation(.easeInOut(duration: 0.3)) {
                        showSplash = false
                    }
                } catch is CancellationError {
                    // Task was cancelled
                } catch {
                    showSplash = false
                }
            }
            // ContentView(viewModel: PostViewModel(postService: PostService()))
            // ContentView(postService: PostService())
        }
        .onChange(of: isDarkMode) { _, newValue in
            UIApplication.shared.connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .flatMap { $0.windows }
                .forEach { $0.overrideUserInterfaceStyle = newValue ? .dark : .light }
        }
    }
}
