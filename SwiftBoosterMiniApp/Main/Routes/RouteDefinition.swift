//
//  RouteDefinition.swift
//  SwiftBoosterMiniApp
//
//  Created by BADR  QABA on 2026-07-13.
//
import CoreApp
import CoreUI
import SwiftBoosterUI

enum RouteDefinition: Codable, Hashable {
    case places
    case newPlace
}

extension RouteDefinition {
    var title: String {
        switch self {
        case .places:
            return StringResource.places.localized(bundle: .coreUIBundle)
        case .newPlace:
            return StringResource.newPlace.localized(bundle: .coreUIBundle)
        }
    }
}
