//
//  MockPostServiceTests.swift
//  SocialPostsTests
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//
import Foundation
import Testing
import Combine
@testable import SocialPosts

final class MockPostServiceTests: PostServiceProtocol {
    
    private let result: Result<Data, Error>
    private(set) var requestCallCount = 0
    private(set) var requestedURL: String?
    private(set) var requestedMethod: HTTPMethod?
    
    init(result: Result<Data, Error>) {
        self.result = result
    }
    
    func request<T: Decodable>(url: String, method: HTTPMethod, body: Data?) async throws -> T {
        requestCallCount += 1
        requestedURL = url
        requestedMethod = method
        
        let data = try result.get()
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}

