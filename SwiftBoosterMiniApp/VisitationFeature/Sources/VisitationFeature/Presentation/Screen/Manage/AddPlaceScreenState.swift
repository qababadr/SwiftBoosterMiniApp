//
//  AddPlaceScreenState.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-07-12.
//
import SwiftBooster
import Foundation

@Data
@Validateable
public struct AddPlaceScreenState {
    public var isLoading: Bool = false
    
    public var shouldValidate: Bool = false
    
    @Validate(.required)
    public var title: String = ""
    
    @Validate(.minLength(5))
    public var description: String = ""
    
    @Validate(.url)
    public var imageUrl: String = ""
}
