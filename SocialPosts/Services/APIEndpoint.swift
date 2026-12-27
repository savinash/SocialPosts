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
    
    // MARK: - Pagination
    
    static func paginatedPosts(page: Int, limit: Int) throws -> String {
        
        guard var components = URLComponents(
            string: posts
        ) else {
            throw URLError(.badURL)
        }
        
        components.queryItems = [
            URLQueryItem(
                name: "_page",
                value: String(page)
            ),
            URLQueryItem(
                name: "_limit",
                value: String(limit)
            )
        ]
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        return url.absoluteString
    }
    /**
     let url = try APIEndpoint.paginatedPosts(
         page: 2,
         limit: 20
     )

     print(url) // https://jsonplaceholder.typicode.com/posts?_page=2&_limit=20
     */
}
