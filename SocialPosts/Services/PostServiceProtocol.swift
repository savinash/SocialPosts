//
//  PostServiceProtocol.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

protocol PostServiceProtocol {
    // func fetchPosts() async throws -> [Post]
    func request<T: Decodable>(url: String, method: HTTPMethod, body: Data?) async throws -> T
}

extension PostServiceProtocol {
    
    func get<T: Decodable>(url: String) async throws -> T {
        try await request(url: url, method: .get, body: nil)
    }
    
    func post<T: Decodable, U: Encodable>(url: String, body: U) async throws -> T {
        try await request(url: url, method: .post, body: JSONEncoder().encode(body))
    }
    
    func put<T: Decodable, U: Encodable>(url: String, body: U) async throws -> T {
        try await request(url: url, method: .put, body: JSONEncoder().encode(body))
    }
    
    func delete<T: Decodable>(url: String) async throws -> T {
        try await request(url: url, method: .delete, body: nil)
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}


