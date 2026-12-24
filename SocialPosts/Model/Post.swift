//
//  Post.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 24/12/2026.
//

import Foundation

struct Post: Codable, Identifiable {
    var id: Int
    var title: String
    var body: String
}
