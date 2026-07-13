//
//  AddPlaceScreen.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-07-12.
//

import CoreUI
import SwiftBoosterUI
import SwiftUI
import CoreApp

public struct AddPlaceScreen: View {

    @Binding
    private var state: AddPlaceScreenState

    private let onEvent: (AddPlaceScreenEvent) -> Void
    
    private let onPlaceAdded: (Place) -> Void

    public init(
        state: Binding<AddPlaceScreenState>,
        onEvent: @escaping (AddPlaceScreenEvent) -> Void,
        onPlaceAdded: @escaping (Place) -> Void
    ) {
        _state = state
        self.onEvent = onEvent
        self.onPlaceAdded = onPlaceAdded
    }

    @EnvironmentObject
    private var snackbar: SnackbarController

    public var body: some View {
        VStack(alignment: .center, spacing: 20) {
            TextInput(
                value: $state.title,
                label: StringResource.title.localized(
                    bundle: .coreUIBundle
                ),
                accessibilityIdentifier: StringResource.title,
                leadingIconName: MediaResource.labelSvgrepoCom,
                iconsColor: .theme().secondary,
                hasError: state.hasTitleError && state.shouldValidate,
                errorContent: StringResource.errTitle
                    .localized(bundle: .coreUIBundle),
            )

            TextInput(
                value: $state.description,
                label: StringResource.description.localized(
                    bundle: .coreUIBundle
                ),
                accessibilityIdentifier: StringResource.description,
                leadingIconName: MediaResource.contentSvgrepoCom,
                iconsColor: .theme().secondary,
                hasError: state.hasDescriptionError && state.shouldValidate,
                errorContent: StringResource.errDescription
                    .localized(bundle: .coreUIBundle),
                multiline: true,
                minHeight: 250,
                maxHeight: 400
            )

            TextInput(
                value: $state.imageUrl,
                label: StringResource.imageUrl.localized(
                    bundle: .coreUIBundle
                ),
                accessibilityIdentifier: StringResource.imageUrl,
                leadingIconName: MediaResource.jpgSvgrepoCom,
                iconsColor: .theme().secondary,
                hasError: state.hasImageUrlError && state.shouldValidate,
                errorContent: StringResource.errImageUrl
                    .localized(bundle: .coreUIBundle),
            )

            ProgressButton(
                isLoading: state.isLoading,
                width: 180,
                backgroundColor: .theme().primary,
                shape: RoundedRectangle(cornerRadius: Theme.medium),
                action: {
                    state = state.copy(shouldValidate: true)

                    if !state.isValidForm {
                        return
                    }

                    onEvent(
                        .add(
                            onSuccess: { place in
                                onPlaceAdded(place)
                                
                                snackbar.show(
                                    message: StringResource
                                        .placedAddedSuccess.localized(
                                            bundle: .coreUIBundle
                                        ),
                                    severity: .success
                                )
                            },
                            onError: {
                                snackbar.show(
                                    message: StringResource
                                        .placedAddedError.localized(
                                            bundle: .coreUIBundle
                                        ),
                                    severity: .error
                                )
                            }
                        )
                    )
                }
            ) {
                Text(
                    StringResource.addPlace.localized(bundle: .coreUIBundle)
                )
                .foregroundColor(.theme().onPrimary)
            }
        }
        .padding()
    }
}

private struct AddPlaceScreenPreview: View {

    @State
    private var state: AddPlaceScreenState = .init()

    @StateObject
    private var snackbarController: SnackbarController = SnackbarController()

    var body: some View {
        ScrollView {
            AddPlaceScreen(
                state: $state,
                onEvent: { event in
                    switch event {
                    case .add(_, _):
                        let status = Bool.random()
                        state = state.copy(isLoading: true)
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            state = state.copy(isLoading: false)
                            
                            snackbarController.show(
                                message: status ? "Place has been added successfully" : "An error occurred while adding the place",
                                severity: status ? .success : .error
                            )
                        }
                    }
                },
                onPlaceAdded: { _ in }
            )
        }
        .snackbarHost(
            data: $snackbarController.data,
            cornerRadius: Theme.medium,
            font: .typography(.bodyMedium, font: Roboto.regular),
            onClose: {
                snackbarController.dismiss()
            }
        )
        .environmentObject(snackbarController)
    }
}

#Preview {
    AddPlaceScreenPreview()
}
