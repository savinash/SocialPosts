//
//  APIEndpoint.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 25/12/2026.
//

import Foundation

enum APIEndpoint {
    static let baseURL = "https://jsonplaceholder.typicode.com"
    static let posts = "\(baseURL)/posts"
    static let users = "\(baseURL)/users"
    static let comments = "\(baseURL)/comments"
    
    static func post(id: Int) -> String {
        "\(posts)/\(id)"
    }
}
