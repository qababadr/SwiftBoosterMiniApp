//
//  VisitationFeatureModule.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-06-24.
//

import Foundation
import SwiftBooster
import Swinject

@Module(feature: "VisitationFeatureModule")
public struct VisitationFeatureModule {

    private static func providePlaceRepository(resolver: Resolver)
        -> PlaceRepository
    {
        return PlaceRepositoryImpl(
            api: resolver.resolve(ApiService.self),
            crypto: resolver.resolve(Crypto.self)
        )
    }

    private static func providePlaceUseCases(resolver: Resolver) throws
        -> PlaceRepositoryUseCases
    {
        guard let repository = resolver.resolve(PlaceRepository.self) else {
            fatalError("PlaceRepository has not been registered.")
        }

        return PlaceRepositoryUseCases(repository: repository)
    }
}
