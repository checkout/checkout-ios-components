//  Copyright © 2026 Checkout.com. All rights reserved.

import Foundation

enum CountryOption: String, CaseIterable, Hashable {
  case unitedKingdom = "GB"
  case unitedArabEmirates = "AE"
  case saudiArabia = "SA"
  case netherlands = "NL"
  case kuwait = "KW"
  case austria = "AT"
  case france = "FR"
  case bahrain = "BH"
  case norway = "NO"
  case sweden = "SE"
  case denmark = "DK"
  case finland = "FI"
  case portugal = "PT"
  case poland = "PL"
  case qatar = "QA"
  case unitedStatesOfAmerica = "US"
  case switzerland = "CH"
  case australia = "AU"
  case oman = "OM"

  var displayName: String { rawValue }

  var accessibilityIdentifier: String {
    "country_option_\(rawValue.lowercased())"
  }
}

enum CurrencyOption: String, CaseIterable, Hashable {
  case gbp = "GBP"
  case aed = "AED"
  case sar = "SAR"
  case eur = "EUR"
  case kwd = "KWD"
  case bhd = "BHD"
  case nok = "NOK"
  case sek = "SEK"
  case dkk = "DKK"
  case pln = "PLN"
  case qar = "QAR"
  case usd = "USD"
  case chf = "CHF"
  case aud = "AUD"
  case omr = "OMR"

  var displayName: String { rawValue }

  var accessibilityIdentifier: String {
    "currency_option_\(rawValue.lowercased())"
  }
}
