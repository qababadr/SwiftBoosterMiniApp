//
//  CoreAppDataModule.swift
//  CoreApp
//
//  Created by BADR  QABA on 2026-06-23.
//
import SwiftBooster
import Swinject

@Module(feature: "CoreAppDataModule")
public struct CoreAppDataModule {
    
    private static func provideApiService(resolver: Resolver) -> ApiService {
        return ApiServiceBuilder()
            .timeout(timeout: Constants.requestTimeout)
            .session(session: .shared)
            .baseUrl(stringUrl: Constants.endPoint)
            .withLogger()
            .build()
    }
    
    private static func provideCryptoService(resolver: Resolver) -> Crypto {
        return DefaultCrypto()
    }
}
