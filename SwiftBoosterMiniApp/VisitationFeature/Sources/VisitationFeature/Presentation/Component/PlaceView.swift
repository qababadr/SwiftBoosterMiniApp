//
//  PlaceView.swift
//  VisitationFeature
//
//  Created by BADR  QABA on 2026-07-12.
//

import CoreApp
import CoreUI
import SwiftBoosterUI
import SwiftUI

public struct PlaceView: View {
    public let place: Place

    public var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let imageUrl = URL(string: place.image) {
                NetworkImage(url: imageUrl)
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 120)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.small))
            }

            VStack(alignment: .leading, spacing: 8) {

                Text(place.title)
                    .font(.typography(.bodyLarge, font: Roboto.bold))
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text(place.description)
                    .font(.typography(.bodyMedium, font: Roboto.regular))
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 0)
        }
        .padding()
    }
}

private struct PlaceViewPreview: View {
    var body: some View {
        PlaceView(
            place: MockData.places.first!
        )
    }
}

#Preview {
    PlaceViewPreview()
}
