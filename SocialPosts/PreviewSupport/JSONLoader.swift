//
//  JSONLoader.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 29/12/2026.
//

import Foundation

#if DEBUG

enum JSONLoader {

    static func load<T: Decodable>(_ filename: String) throws -> T {

        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            throw CocoaError(.fileNoSuchFile)
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}

#endif
