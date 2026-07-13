//
//  PlaceRepository.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-06-24.
//
import CoreApp
import SwiftBooster

@Usecaseable
public protocol PlaceRepository: Sendable {
    func getPlaces() async throws -> [Place]
}
