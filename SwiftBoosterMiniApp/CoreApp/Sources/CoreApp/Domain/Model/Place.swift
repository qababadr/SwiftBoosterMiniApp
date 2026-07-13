//
//  Place.swift
//  CoreApp
//
//  Created by BADR  QABA on 2026-06-24.
//

public struct Place: Sendable, Identifiable, Codable, Equatable, Hashable {
    public let id: Int
    public let title: String
    public let description: String
    public let image: String
    
    public init(id: Int, title: String, description: String, image: String) {
        self.id = id
        self.title = title
        self.description = description
        self.image = image
    }
}
