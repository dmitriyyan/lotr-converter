//
//  ExchangeRate.swift
//  LOTRConverter
//
//

import SwiftUI

struct ExchangeRate: View {
  let leftImage: ImageResource
  let middleText: String
  let rightImage: ImageResource

  var body: some View {
    HStack {
      Image(leftImage)
        .resizable()
        .scaledToFit()
        .frame(height: 33)
      Text(middleText)
      Image(rightImage)
        .resizable()
        .scaledToFit()
        .frame(height: 33)
    }
  }
}

#Preview {
  ExchangeRate(
    leftImage: .goldpiece,
    middleText: "1 Gold Piece = 4 Gold Pennies",
    rightImage: .goldpenny
  )
}
