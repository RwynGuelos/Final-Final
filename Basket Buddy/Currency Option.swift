//
//  Currency Option.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-28.
//

//import Foundation
//
//struct Currency_Option: Identifiable {
//    let id = UUID()
//    let code: String
//    let symbol: String
//}
//
//struct CurrencyHelper {
//
//    static func name(for code: String) -> String {
//        let locale = Locale.current
//        return locale.localizedString(forCurrencyCode: code) ?? code
//    }
//    
//    static var allCurrencies: [Currency_Option] {
//
//        let locales = Locale.availableIdentifiers
//
//        let currencyCodes = Set(locales.compactMap {
//            Locale(identifier: $0).currency?.identifier
//        })
//
//        return currencyCodes.compactMap { code in
//            let locale = Locale(identifier: Locale.identifier(fromComponents: [
//                NSLocale.Key.currencyCode.rawValue: code
//            ]))
//
//            return Currency_Option(
//                code: code,
//                symbol: locale.currencySymbol ?? code
//            )
//        }
//        .sorted { $0.code < $1.code }
//    }
//
//    static func symbol(for code: String) -> String {
//        let locale = Locale(identifier: Locale.identifier(fromComponents: [
//            NSLocale.Key.currencyCode.rawValue: code
//        ]))
//        return locale.currencySymbol ?? code
//    }
//}


import Foundation

struct Currency {
    let code: String
    let symbol: String
    let rate: Double // relative to CAD
}

struct CurrencyManager {
    static let currencies: [String: Currency] = [
        "CAD": Currency(code: "CAD", symbol: "$", rate: 1.0),
        "USD": Currency(code: "USD", symbol: "$", rate: 0.74),
        "EUR": Currency(code: "EUR", symbol: "€", rate: 0.68)
    ]
}
