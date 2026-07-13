//
//  PlacesScreenEvent.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-07-09.
//
import CoreApp

public enum PlacesScreenEvent {
    case getPlaces(
        onError: () -> Void
    )
    
    case refreshData(newPlace: Place)
}
