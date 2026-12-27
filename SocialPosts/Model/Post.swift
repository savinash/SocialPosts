//
//  Post.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

struct Post: Codable, Identifiable, Equatable, Hashable { // Equatable - See description below // Hashable - when i tried NavigationLink(value: post) { Xcode started giving errors. so need to add Hashable protocol here
    var id: Int
    var title: String
    var body: String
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
