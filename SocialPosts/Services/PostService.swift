//
//  PostService.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation
import Combine

struct PostService: PostServiceProtocol {
    
    static let shared = PostService()
    
    func makeRequest () {
        
    }
    
//    func get() -> [] {
//        
//    }
    
    
    func fetchPosts() async throws -> [Post] {
    
        guard let url = URL(string: APIEndpoint.allPostsURL) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse,
              (200...299).contains(response.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        let posts = try JSONDecoder().decode([Post].self, from: data)
        
//        var posts: [Post] = []
//        let post1 = Post( id: 1, title: "Preview Title", body: "Preview Body")
//        posts.append(post1)
        return posts
    }
}
