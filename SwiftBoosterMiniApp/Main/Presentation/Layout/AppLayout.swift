//
//  AppLayout.swift
//  SwiftBoosterMiniApp
//
//  Created by BADR  QABA on 2026-07-13.
//

import CoreApp
import CoreUI
import SwiftBoosterUI
import SwiftUI
import VisitationFeature

struct AppLayout: View {

    let placesScreenState: PlacesScreenState
    let onPlacesScreenEvent: (PlacesScreenEvent) -> Void

    @Binding
    var addPlaceScreenState: AddPlaceScreenState

    let onAddPlaceScreenEvent: (AddPlaceScreenEvent) -> Void

    @EnvironmentObject
    internal var router: Router<RouteDefinition>

    @Binding
    var isDarkTheme: Bool

    @State
    var isMenuExpanded: Bool = false

    @EnvironmentObject
    internal var snackbar: SnackbarController

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .bottomTrailing) {

                Navigation(
                    path: $router.navigationStack,
                    root: .places,
                    header: {
                        header
                            .padding(.top, 30)
                            .padding(.trailing, 10)
                    },
                    mainContent: { screen in
                        buildRoutes(destination: screen)
                            .background(Color.theme().background)
                    },
                    footer: {
                        footer
                    }
                )
                .mainContentMinHeight(geometry.size.height * 0.9)

                if router.currentDestination() != .newPlace {

                    Button(action: {
                        router.navigate(to: .newPlace)
                    }) {
                        Image(systemName: "plus")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30)
                    }
                    .buttonStyle(.borderedProminent)
                    .clipShape(Circle())
                    .tint(.theme().primary)
                    .padding(.trailing)
                }
            }
        }
    }
}

extension AppLayout {
    private var header: some View {
        HStack {
            
            if router.currentDestination() != .places {
                Button(action: {
                    router.navigateBack()
                }) {
                    Image(MediaResource.arrowLeftSvgrepoCom, bundle: .SwiftBoosterUIBundle)
                        .resizable()
                        .foregroundColor(.theme().onBackground)
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                }
            }
            
            Spacer()

            Button {
                withAnimation(.easeInOut) {
                    isMenuExpanded.toggle()
                }
            } label: {
                Image(MediaResource.menu, bundle: .SwiftBoosterUIBundle)
                    .resizable()
                    .foregroundColor(.theme().onBackground)
                    .scaledToFit()
                    .frame(width: 30, height: 30)
            }
            .accessibilityIdentifier("user-menu")
        }
        .sheet(isPresented: $isMenuExpanded) {
            VStack {
                HStack(spacing: 12) {
                    Image(
                        MediaResource.paletteColored,
                        bundle: .SwiftBoosterUIBundle
                    )
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)

                    Text(
                        StringResource.switchTheme.localized(
                            bundle: .coreUIBundle
                        )
                    )
                    .font(.typography(.bodyMedium, font: Roboto.regular))
                    .foregroundStyle(Color.theme().onBackground)

                    Spacer()

                    ThemeSwitch(
                        isDarkTheme: $isDarkTheme,
                        darkIcon: {
                            Image(systemName: "moon.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 12, height: 12)
                        },
                        lightIcon: {
                            Image(systemName: "sun.max.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 12, height: 12)
                        }
                    )
                }
                .padding(.top, 30)
                .padding(.horizontal)

                Spacer()
            }
            .sheetHeight(height: 250)
        }
        .animation(.easeInOut, value: isMenuExpanded)
        .padding(.top, 20)
        .padding(.horizontal)
    }

    private var footer: some View {
        VStack {
            Text(StringResource.copyright.localized(bundle: .coreUIBundle))
                .font(.typography(.bodyMedium, font: Roboto.regular))
                .foregroundColor(.theme().onPrimary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background(Color.theme().primary)
    }
}
