//
//  Currency.swift
//  LOTRConverter
//

import SwiftUI

enum Currency: String, CaseIterable, Identifiable {
  case copperPenny
  case silverPenny
  case silverPiece
  case goldPenny
  case goldPiece

  var conversionValue: Double {
    switch self {
    case .copperPenny: 6400
    case .silverPenny: 64
    case .silverPiece: 16
    case .goldPenny: 4
    case .goldPiece: 1
    }
  }

  var image: ImageResource {
    switch self {
    case .copperPenny: .copperpenny
    case .silverPenny: .silverpenny
    case .silverPiece: .silverpiece
    case .goldPenny: .goldpenny
    case .goldPiece: .goldpiece
    }
  }

  var name: String {
    switch self {
    case .copperPenny: "Copper Penny"
    case .silverPenny: "Silver Penny"
    case .silverPiece: "Silver Piece"
    case .goldPenny: "Gold Penny"
    case .goldPiece: "Gold Piece"
    }
  }

  var id: String { self.rawValue }

  func convert(_ amount: String, to currency: Currency) -> String {
    guard let amountValue = Double(amount) else {
      return ""
    }

    let result = (currency.conversionValue / self.conversionValue) * amountValue
    return String(format: "%.2f", result)
  }
}
