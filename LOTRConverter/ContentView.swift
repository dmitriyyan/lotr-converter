//
//  ContentView.swift
//  LOTRConverter
//

import SwiftUI
import TipKit

struct ContentView: View {
  @State private var showExchangeInfo = false
  @State private var showSelectCurrency = false

  @State private var leftAmount = ""
  @State private var rightAmount = ""

  @AppStorage("LeftCurrency")
  private var leftCurrency: Currency = .copperPenny

  @AppStorage("RightCurrency")
  private var rightCurrency: Currency = .silverPenny

  @FocusState var leftTyping
  @FocusState var rightTyping

  let currencyTip = CurrencyTip()

  var body: some View {
    VStack {
      Image(decorative: "prancingpony")
        .resizable()
        .scaledToFit()
        .frame(height: 200)

      Text("Currency Exchange")
        .font(.largeTitle)
        .foregroundStyle(.white)

      HStack {
        VStack {
          HStack {
            Image(leftCurrency.image)
              .resizable()
              .scaledToFit()
              .frame(height: 33)

            Text(leftCurrency.name)
              .font(.headline)
              .foregroundStyle(.white)
          }
          .padding(.bottom, -5)
          .onTapGesture {
            showSelectCurrency.toggle()
            currencyTip.invalidate(reason: .actionPerformed)
          }
          .popoverTip(currencyTip, arrowEdge: .bottom)

          TextField("Amount", text: $leftAmount)
            .textFieldStyle(.roundedBorder)
            .focused($leftTyping)
        }

        Image(systemName: "equal")
          .font(.largeTitle)
          .foregroundStyle(.white)
          .symbolEffect(.pulse)

        VStack {
          HStack {
            Text(rightCurrency.name)
              .font(.headline)
              .foregroundStyle(.white)
            Image(rightCurrency.image)
              .resizable()
              .scaledToFit()
              .frame(height: 33)
          }
          .padding(.bottom, -5)
          .onTapGesture {
            showSelectCurrency.toggle()
            currencyTip.invalidate(reason: .actionPerformed)
          }

          TextField("Amount", text: $rightAmount)
            .textFieldStyle(.roundedBorder)
            .multilineTextAlignment(.trailing)
            .focused($rightTyping)
        }
      }
      .padding()
      .background(.black.opacity(0.5))
      .clipShape(.capsule)
      .keyboardType(.decimalPad)

      Spacer()

      HStack {
        Spacer()

        Button {
          showExchangeInfo.toggle()
        } label: {
          Image(systemName: "info.circle.fill")
            .font(.largeTitle)
            .foregroundStyle(.white)
        }
      }
      .padding(.trailing)
    }
    .task {
      try? Tips.configure()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(
      Image(decorative: "background")
        .resizable()
        .ignoresSafeArea()
    )
    .onChange(of: leftAmount) {
      if leftTyping {
        rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
      }
    }
    .onChange(of: rightAmount) {
      if rightTyping {
        leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
      }
    }
    .onChange(of: leftCurrency) {
      leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
    }
    .onChange(of: rightCurrency) {
      rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
    }
    .onTapGesture {
      rightTyping = false
      leftTyping = false
    }
    .sheet(isPresented: $showExchangeInfo) { ExchangeInfo() }
    .sheet(isPresented: $showSelectCurrency) {
      SelectCurrency(
        startingCurrency: $leftCurrency,
        targetCurrency: $rightCurrency
      )
    }
  }
}

#Preview {
  ContentView()
}
