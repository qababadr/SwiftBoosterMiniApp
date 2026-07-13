//
//  PlaceRepositoryImpl.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-06-24.
//
import SwiftBooster
import CoreApp

public final class PlaceRepositoryImpl : PlaceRepository {
    
    private let api: ApiService?
    private let crypto: Crypto?
        
    public init(
        api: ApiService?,
        crypto: Crypto?
    ) {
        self.api = api
        self.crypto = crypto
    }
    
    public func getPlaces() async throws -> [Place] {
        guard let api
        else { throw ApiException(message: "Missing dependencies") }
        
        let response: [PlaceDTO] = try await api.rawGet(
            endPoint: "fake_data.json",
            of: [PlaceDTO].self
        )
        
        return response.map { $0.toPlace() }
    }
    
    
}
