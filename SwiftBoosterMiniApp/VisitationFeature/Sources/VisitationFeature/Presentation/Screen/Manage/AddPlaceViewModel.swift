//
//  AddPlaceViewModel.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-07-12.
//

import Foundation
import CoreApp

@MainActor
public class AddPlaceViewModel: ObservableObject {
    
    @Published
    public var state: AddPlaceScreenState = AddPlaceScreenState()

    public init() {}
    
    
    public func onEvent(event: AddPlaceScreenEvent) async {
        switch event {
            
        case .add(onSuccess: let onSuccess, onError: let onError):
            await add(onSuccess: onSuccess, onError: onError)
        }
    }
        
    private func add(
        onSuccess: @escaping(Place) -> Void,
        onError: @escaping() -> Void
    ) async {
        
        if !state.isValidForm {
            return
        }
            
        state = state.copy(isLoading: true)
        
        defer {
            state = state.copy(isLoading: false)
        }
        
        do {
            let place = Place(
                id: Int.random(in: 100_000...999_999),
                title: state.title,
                description: state.description,
                image: state.imageUrl
            )
            
            try await Task.sleep(nanoseconds: 1_500_000_000)
            
            onSuccess(place)
            
            state = state.copy(
              shouldValidate: false,
              title: "",
              description: "",
              imageUrl: ""
            )
        } catch {
            onError()
        }
    }
}
