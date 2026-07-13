import SwiftUI
//
//  RouteBuilder.swift
//  SwiftBoosterMiniApp
//
//  Created by BADR  QABA on 2026-07-13.
//
import VisitationFeature

extension AppLayout {

    @ViewBuilder
    func buildRoutes(destination: RouteDefinition) -> some View {
        switch destination {
        case .places:
            PlacesScreen(
                state: placesScreenState,
                onEvent: onPlacesScreenEvent
            )

        case .newPlace:
            AddPlaceScreen(
                state: $addPlaceScreenState,
                onEvent: onAddPlaceScreenEvent,
                onPlaceAdded: { place in
                    onPlacesScreenEvent(
                        .refreshData(newPlace: place)
                    )
                }
            )
        }
    }
}
