//
//  ExchangeInfo.swift
//  LOTRConverter
//

import SwiftUI

struct ExchangeInfo: View {
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    ZStack {
      Image(decorative: "parchment")
        .resizable()
        .ignoresSafeArea()
        .background(.brown)

      VStack {

        Text("Exchange Rates")
          .font(.largeTitle)
          .tracking(3)

        Text(
          """
          Here at the Prancing Pony, we are happy to offer you a place where \
          you can exchange all the known currencies in the entire world except \
          one. We used to take Brandy Bucks, but after finding out that it \
          was a person instead of a piece of paper, we realized it had no \
          value to us. Below is a simple guide to our currency exchange rates:
          """
        )
        .font(.title3)
        .padding()

        ExchangeRate(
          leftImage: .goldpiece,
          middleText: "1 Gold Piece = 4 Gold Pennies",
          rightImage: .goldpenny
        )
        ExchangeRate(
          leftImage: .goldpenny,
          middleText: "1 Gold Penny = 4 Silver Piece",
          rightImage: .silverpiece
        )
        ExchangeRate(
          leftImage: .silverpiece,
          middleText: "1 Silver Piece = 4 Silver Pennies",
          rightImage: .silverpenny
        )
        ExchangeRate(
          leftImage: .silverpenny,
          middleText: "1 Silver Penny = 100 Copper Pennies",
          rightImage: .copperpenny
        )

        Button("Done") {
          dismiss()
        }
        .buttonStyle(.borderedProminent)
        .tint(.brown.mix(with: .black, by: 0.2))
        .font(.largeTitle)
        .padding()
        .foregroundStyle(.white)
      }
      .foregroundStyle(.black)

    }
  }
}

#Preview {
  ExchangeInfo()
}
