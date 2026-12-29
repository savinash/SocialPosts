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
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: PostViewModel(postService: PostService()))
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
