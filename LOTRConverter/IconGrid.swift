//
//  IconGrid.swift
//  LOTRConverter
//

import SwiftUI

struct IconGrid: View {
  @Binding var selectedCurrency: Currency

  var body: some View {
    LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {

      ForEach(Currency.allCases) { currency in
        let icon = CurrencyIcon(
          currencyImage: currency.image,
          currencyName: currency.name
        )
        if selectedCurrency == currency {
          icon
            .shadow(color: .black, radius: 10)
            .overlay {
              RoundedRectangle(cornerRadius: 25)
                .stroke(lineWidth: 3)
                .opacity(0.5)
            }
        } else {
          icon
            .onTapGesture {
              selectedCurrency = currency
            }
        }
      }
    }

  }
}

#Preview {
  IconGrid(selectedCurrency: .constant(.copperPenny))
}
