//
//  AddPlaceScreenEvent.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-07-12.
//
import CoreApp

public enum AddPlaceScreenEvent {
    case add(
        onSuccess: (Place) -> Void,
        onError: () -> Void
    )
}
