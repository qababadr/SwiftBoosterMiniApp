//
//  PlacesScreen.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-06-24.
//

import CoreApp
import CoreUI
import SwiftBoosterUI
import SwiftUI

public struct PlacesScreen: View {
    private let state: PlacesScreenState
    private let onEvent: (PlacesScreenEvent) -> Void

    @EnvironmentObject
    private var snackbar: SnackbarController

    @State
    private var selectedPlace: Place? = nil

    public init(
        state: PlacesScreenState,
        onEvent: @escaping (PlacesScreenEvent) -> Void
    ) {
        self.state = state
        self.onEvent = onEvent
    }

    public var body: some View {
        VStack {

            if !state.isLoading && state.places.isEmpty {
                VStack(spacing: 16) {
                    Image(MediaResource.emptyPlaces, bundle: .coreUIBundle)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100)

                    Text(
                        StringResource.emptyPlaces.localized(
                            bundle: .coreUIBundle
                        )
                    )
                    .font(.typography(.bodyLarge, font: Roboto.italic))
                    .foregroundColor(.theme().secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            LazyVStack(spacing: 20) {
                ForEach(state.places, id: \.id) { place in
                    PlaceView(place: place)
                        .onTapGesture { selectedPlace = place }
                }
            }
            .onAppear {
                if state.places.isEmpty {
                    loadData()
                }
            }
        }
        .sheet(
            item: $selectedPlace,
            onDismiss: { selectedPlace = nil }
        ) { place in
            ScrollView(showsIndicators: false) {
                buildPlaceDetail(place: place)
            }
            .sheetHeight(height: 450)
        }
    }

    private func loadData() {
        onEvent(
            .getPlaces(onError: {
                snackbar.show(
                    message: StringResource
                        .errLoadingPlaces
                        .localized(bundle: .coreUIBundle),
                    severity: .error
                )
            })
        )
    }
}

extension PlacesScreen {
    private func buildPlaceDetail(place: Place) -> some View {
        VStack {
            if let image = URL(string: place.image) {
                NetworkImage(url: image)
                    .scaledToFit()
            }

            Text(place.title)
                .font(.typography(.bodyLarge, font: Roboto.bold))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .padding(.top, 8)

            Text(place.description)
                .font(.typography(.bodyMedium, font: Roboto.regular))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.leading)
                .padding()
        }
    }
}

private struct PlacesScreenPreview: View {

    @State
    private var state = PlacesScreenState()

    var body: some View {
        ScrollView {
            PlacesScreen(
                state: state,
                onEvent: { event in
                    switch event {
                    case .getPlaces(_):
                        state = state.copy(isLoading: true)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            state = state.copy(
                                isLoading: false,
                                places: MockData.places
                            )
                        }
                    case .refreshData:
                        break
                    }
                }
            )
        }
    }
}

#Preview {
    PlacesScreenPreview()
}
