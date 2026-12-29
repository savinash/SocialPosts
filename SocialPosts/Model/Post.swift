//
//  Post.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

struct Post: Codable, Identifiable, Equatable, Hashable {
    // Equatable - See description below
    // Hashable - when i tried NavigationLink(value: post) { Xcode started giving errors. so need to add Hashable protocol here
    var userId: Int = 1
    var id: Int
    var title: String
    var body: String
}

struct Comment: Codable, Identifiable, Equatable {
    let postId: Int
    let id: Int
    let name: String
    let email: String
    let body: String
}

struct User: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
}

// Assert
// #expect(viewModel.post == expectedPost)

/**
 
 4. Simplify comparison using Equatable
 Instead of comparing every property individually, make your Post model conform to Equatable.
 struct Post: Codable, Identifiable, Equatable {

     var id: Int
     var title: String
     var body: String
 }
 */
