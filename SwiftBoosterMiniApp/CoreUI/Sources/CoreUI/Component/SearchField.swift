//
//  SearchField.swift
//  CoreUI
//
//  Created by BADR  QABA on 2026-06-27.
//

import SwiftUI
import SwiftBoosterUI

public struct SearchField: View {
    
    private let canSearch: Bool
    
    @State
    private var isSearchActive = false
    
    @Binding
    var searchQuery: String
    
    private let onSearch: () -> Void
    
    public init(
        searchQuery: Binding<String>,
        onSearch: @escaping () -> Void ,
        canSearch: Bool = false,
    ) {
        _searchQuery = searchQuery
        self.canSearch = canSearch
        self.onSearch = onSearch
    }
    
    public var body: some View {
        TextInput(
            value: $searchQuery,
            label: "Search...",
            trailingIconName: MediaResource.magnify,
            iconsColor: .theme().onBackground,
            cornerRadius: 25,
            onTrailingIconClick: {
                if canSearch {
                    onSearch()
                }
            },
            background: .theme().surface
        )
        .tint(Color.theme().primary)
    }
}

private struct SearchFieldPreviewWrapper: View {
    
    @State
    private var query: String = ""
    
    @StateObject
    private var snackbar: SnackbarController = SnackbarController()
    
    init() {
        //continue building the app
        ThemeManager.setProvider(AppTheme())
    }
    
    var body: some View {
        VStack(spacing: 24) {
            SearchField(
                searchQuery: $query,
                onSearch: {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: {
                        snackbar.show(
                            message: "Searched for query: \(self.query)",
                            severity: .info
                        )
                    }
                    )
                },
                canSearch: !query.isEmpty
            )
            Spacer()
        }
        .background(Color.theme().background)
        .snackbarHost(
            data: $snackbar.data,
            font: .typography(.bodyMedium, font: Roboto.regular),
            onClose: {
                snackbar.dismiss()
            }
        )
        .environmentObject(snackbar)
    }
}

#Preview {
    SearchFieldPreviewWrapper()
}
