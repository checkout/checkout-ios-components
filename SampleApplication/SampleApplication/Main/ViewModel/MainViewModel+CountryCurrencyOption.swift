//  Copyright © 2026 Checkout.com. All rights reserved.

import Foundation

enum CountryOption: String, CaseIterable, Hashable {
  case gb = "GB"
  case ae = "AE"
  case sa = "SA"
  case nl = "NL"
  case kw = "KW"
  case at = "AT"
  case fr = "FR"
  case bh = "BH"
  case no = "NO"
  case se = "SE"
  case dk = "DK"
  case fi = "FI"
  case pt = "PT"
  case pl = "PL"
  case qa = "QA"
  case us = "US"
  case ch = "CH"
  case au = "AU"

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

  var displayName: String { rawValue }

  var accessibilityIdentifier: String {
    "currency_option_\(rawValue.lowercased())"
  }
}
