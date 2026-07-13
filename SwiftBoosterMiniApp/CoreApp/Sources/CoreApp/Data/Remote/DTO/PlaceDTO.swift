//
//  PlaceDTO.swift
//  CoreApp
//
//  Created by BADR  QABA on 2026-06-24.
//

public struct PlaceDTO: Sendable, Codable {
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
    
    private enum CodingKeys: String, CodingKey {
        case id, title, description, image
    }
}
