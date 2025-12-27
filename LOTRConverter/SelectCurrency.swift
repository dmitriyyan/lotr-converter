//
//  SelectCurrency.swift
//  LOTRConverter
//

import SwiftUI

struct SelectCurrency: View {
  @Environment(\.dismiss) private var dismiss
  @Binding var startingCurrency: Currency
  @Binding var targetCurrency: Currency

  var body: some View {
    ZStack {
      Image(decorative: "parchment")
        .resizable()
        .ignoresSafeArea()
        .background(.brown)

      VStack {
        Text("Select the currency you are starting with:")
          .fontWeight(.bold)

        IconGrid(selectedCurrency: $startingCurrency)

        Text("Select the currency you would like to convert to:")
          .fontWeight(.bold)
          .padding(.top)

        IconGrid(selectedCurrency: $targetCurrency)

        Button("Done") {
          dismiss()
        }
        .buttonStyle(.borderedProminent)
        .tint(.brown.mix(with: .black, by: 0.2))
        .font(.largeTitle)
        .padding()
        .foregroundStyle(.white)
      }
      .padding()
      .multilineTextAlignment(.center)
      .foregroundStyle(.black)
    }
  }
}

#Preview {
  @Previewable @State var startingCurrency: Currency = .copperPenny
  @Previewable @State var targetCurrency: Currency = .silverPenny

  SelectCurrency(
    startingCurrency: $startingCurrency,
    targetCurrency: $targetCurrency
  )
}
