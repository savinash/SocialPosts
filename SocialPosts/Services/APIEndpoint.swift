//
//  APIEndpoint.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 25/12/2026.
//

import Foundation

struct APIEndpoint {
    static let baseURL = "https://jsonplaceholder.typicode.com"
    
    static var allPostsURL: String {
        "\(baseURL)/posts"
    }
    
    static func addPost(id: Int) -> String {
        "\(baseURL)/posts/\(id)"
    }
}
