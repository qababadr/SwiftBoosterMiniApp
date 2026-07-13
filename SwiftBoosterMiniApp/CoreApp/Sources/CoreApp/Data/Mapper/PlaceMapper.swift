//
//  PlaceMapper.swift
//  CoreApp
//
//  Created by BADR  QABA on 2026-06-24.
//

public extension PlaceDTO {
    func toPlace() -> Place {
        return Place(
            id: id,
            title: title,
            description: description,
            image: image
        )
    }
}
