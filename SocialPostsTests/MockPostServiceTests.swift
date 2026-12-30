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
    
    private let result: Result<Data, Error>?
    private(set) var requestCallCount = 0
    private(set) var requestedURL: String?
    private(set) var requestedMethod: HTTPMethod?
    
    private let responses: [String: Result<Data, Error>]
    private let lock = NSLock()
    private(set) var requestedURLs: [String] = []

    // MARK: - Single Response
    init(result: Result<Data, Error>) {
        self.result = result
        self.responses = [:]
    }
    
    // MARK: - Multiple Responses
    init(responses: [String: Result<Data, Error>]) {
        self.result = nil
        self.responses = responses
    }
    
    func request<T: Decodable>(
            url: String,
            method: HTTPMethod,
            body: Data?
        ) async throws -> T {

            lock.withLock {

                requestCallCount += 1
                requestedURL = url
                requestedMethod = method
                requestedURLs.append(url)
            }

            guard let response = responses[url] ?? result else {

                throw URLError(.resourceUnavailable)
            }

            let data = try response.get()

            return try JSONDecoder().decode(
                T.self,
                from: data
            )
        }
}

