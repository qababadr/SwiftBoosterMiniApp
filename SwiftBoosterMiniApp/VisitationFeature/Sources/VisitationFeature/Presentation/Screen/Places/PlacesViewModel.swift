//
//  PlacesViewModel.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-06-24.
//

import Foundation

@MainActor
public class PlacesViewModel: ObservableObject {

    @Published
    public var state: PlacesScreenState = PlacesScreenState()

    private let useCases: PlaceRepositoryUseCases

    public init(useCases: PlaceRepositoryUseCases) {
        self.useCases = useCases
    }

    public func onEvent(event: PlacesScreenEvent) async {
        switch event {
            
        case .getPlaces(onError: let onError):
            await getPlaces(onError: onError)
            
        case .refreshData(newPlace: let place):
            var newPlaces = state.places
            newPlaces.append(place)
            state = state.copy(places: newPlaces)
        }
    }
        
    private func getPlaces(onError: @escaping () -> Void) async {
        
        state = state.copy(isLoading: true)
        
        defer {
            state = state.copy(isLoading: false)
        }
        
        do {
            let places = try await useCases.getPlaces()
            
            state = state.copy(places: places)
        } catch {
            onError()
        }
    }
}
