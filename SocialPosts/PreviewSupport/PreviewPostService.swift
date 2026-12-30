//
//  PreviewPostService.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 29/12/2026.
//

import Foundation

#if DEBUG

struct PreviewPostService: PostServiceProtocol {

    var delay: Duration = .milliseconds(500)
    var shouldFail = false

    func request<T: Decodable>(url: String, method: HTTPMethod, body: Data?) async throws -> T {

        guard let components = URLComponents(string: url), method == .get else {
            throw URLError(.unsupportedURL)
        }

        try await Task.sleep(for: delay)

        if shouldFail {
            throw URLError(.notConnectedToInternet)
        }

        let path = components.path
        let data: Data

        switch path {
        // MARK: - Posts
        case "/posts":
            let posts: [Post] = try JSONLoader.load("posts")
            let pagePosts = try paginatedPosts(posts, components: components)

            data = try JSONEncoder().encode(pagePosts)

        // MARK: - Comments
        case let path where path.hasSuffix("/comments"):
            guard let postId = Int(path.split(separator: "/").dropLast().last ?? "") else {
                throw URLError(.badURL)
            }
            let comments: [Comment] = try JSONLoader.load("comments")
            let filteredComments = comments.filter {$0.postId == postId}
            data = try JSONEncoder().encode(filteredComments)

        // MARK: - Author
        case let path where path.hasPrefix("/users/"):
            guard let userId = Int(path.split(separator: "/").last ?? "") else {
                throw URLError(.badURL)
            }
            let users: [User] = try JSONLoader.load("users")
            guard let user = users.first(where: {$0.id == userId}) else {
                throw URLError(.resourceUnavailable)
            }
            data = try JSONEncoder().encode(user)

        default:
            throw URLError(.unsupportedURL)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }

    // MARK: - Pagination
    private func paginatedPosts(_ posts: [Post], components: URLComponents) throws -> [Post] {
        let page = Int(components.queryItems?.first(where: { $0.name == "_page" })?.value ?? "1") ?? 1
        let limit = Int(components.queryItems?.first(where: { $0.name == "_limit" })?.value ?? "20") ?? 20

        guard page > 0, limit > 0 else {
            throw URLError(.badURL)
        }
        return Array(posts.dropFirst((page - 1) * limit).prefix(limit))
    }
}

#endif
