//
//  SwiftBoosterMiniAppApp.swift
//  SwiftBoosterMiniApp
//
//  Created by BADR  QABA on 2026-06-23.
//

import CoreApp
import CoreUI
import SwiftBooster
import SwiftBoosterUI
import SwiftUI
import VisitationFeature

@DIEntryPoint(modules: [
    CoreAppDataModule.self,
    VisitationFeatureModule.self
])
@main
struct SwiftBoosterMiniAppApp: App {

    @StateObject
    private var placesViewModel: PlacesViewModel

    @StateObject
    private var addPlaceViewModel: AddPlaceViewModel = AddPlaceViewModel()

    @StateObject
    private var snackbarController: SnackbarController = SnackbarController()

    @StateObject
    private var router: Router<RouteDefinition> = Router()

    @State
    private var isDarkTheme: Bool = false

    init() {
        SwiftBoosterMiniAppAppDependencies
            .shared
            .installDependencies()

        FontLoader.register(Roboto.self, bundle: .SwiftBoosterUIBundle)
        
        ThemeManager.setProvider(AppTheme())

        UINavigationBar.appearance().largeTitleTextAttributes = [
            .foregroundColor: UIColor(.theme().onPrimary)
        ]

        UINavigationBar.appearance().tintColor = UIColor(.theme().primary)
        UINavigationBar.appearance().isTranslucent = true
        UITableView.appearance().backgroundColor = UIColor.clear

        @Inject
        var placeUseCases: PlaceRepositoryUseCases

        _placesViewModel = StateObject(
            wrappedValue: PlacesViewModel(useCases: placeUseCases)
        )
    }

    var body: some Scene {
        WindowGroup {
            AppLayout(
                placesScreenState: placesViewModel.state,
                onPlacesScreenEvent: { event in
                    Task {
                        await placesViewModel.onEvent(event: event)
                    }
                },
                addPlaceScreenState: $addPlaceViewModel.state,
                onAddPlaceScreenEvent: { event in
                    Task {
                        await addPlaceViewModel.onEvent(event: event)
                    }
                },
                isDarkTheme: $isDarkTheme
            )
            .snackbarHost(
                data: $snackbarController.data,
                cornerRadius: Theme.medium,
                font: .typography(.bodyMedium, font: Roboto.regular),
                onClose: snackbarController.dismiss
            )
            .preferredColorScheme(isDarkTheme ? .dark : .light)
            .onAppear {
                router.navigationStack.append(.places)
            }
        }
        .environmentObject(snackbarController)
        .environmentObject(addPlaceViewModel)
        .environmentObject(placesViewModel)
        .environmentObject(router)
    }
}
