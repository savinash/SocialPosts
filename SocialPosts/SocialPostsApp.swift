//
//  SocialPostsApp.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import SwiftUI

@main
struct SocialPostsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: PostViewModel(postService: PostService()))
        }
    }
}
