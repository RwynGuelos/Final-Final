//
//  Settings View.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-28.
//

//import SwiftUI
//
//struct Settings_View: View {
//
//    @Binding var selectedTheme: String
//    @Binding var background: Color
//    @Binding var selectedCurrency: String
//
//    @State private var notificationsOn = true
//
//    @Environment(\.dismiss) var dismiss
//
//    var body: some View {
//
//        ZStack {
//            background.ignoresSafeArea()
//
//            NavigationStack {
//
//                Form {
//
//                    Section(header: Text("Notifications")) {
//                        Toggle("Enable Notifications", isOn: $notificationsOn)
//                    }
//
//                    Section(header: Text("Appearance")) {
//
//                        Picker("Theme", selection: $selectedTheme) {
//                            ForEach(Theme_Background.colors.keys.sorted(), id: \.self) { key in
//                                Text(key)
//                            }
//                        }
//                        .pickerStyle(.menu)
//
//                        .onChange(of: selectedTheme) { value in
//                            withAnimation {
//                                background = Theme_Background.colors[value] ?? .white
//                            }
//                        }
//                    }
//
//                    Section(header: Text("Currency")) {
//
//                        Picker("Currency", selection: $selectedCurrency) {
//
//                            ForEach(CurrencyHelper.allCurrencies) { currency in
//                                Text("\(currency.code) (\(CurrencyHelper.name(for: currency.code)) \(currency.symbol)")                            }
//                        }
//                        .pickerStyle(.menu)
//                    }
//                }
//
//                .navigationTitle("Settings")
//
//                .toolbar {
//                    ToolbarItem(placement: .topBarTrailing) {
//                        Button("Done") {
//                            dismiss()
//                        }
//                    }
//                }
//
//                .onAppear {
//                    background = Theme_Background.colors[selectedTheme] ?? .white
//                }
//            }
//        }
//    }
//}


import SwiftUI

struct Settings_View: View {

    @Binding var selectedTheme: String
    @Binding var background: Color
    @Binding var selectedCurrency: String

    @State private var notificationsOn = true

    @Environment(\.dismiss) var dismiss

    var body: some View {

        ZStack {
            background.ignoresSafeArea()

            NavigationStack {

                Form {

                    Section(header: Text("Notifications")) {
                        Toggle("Enable Notifications", isOn: $notificationsOn)
                    }

                    Section(header: Text("Appearance")) {

                        Picker("Theme", selection: $selectedTheme) {
                            ForEach(Theme_Background.colors.keys.sorted(), id: \.self) { key in
                                Text(key)
                            }
                        }
                        .pickerStyle(.menu)

                        .onChange(of: selectedTheme) { value in
                            withAnimation {
                                background = Theme_Background.colors[value] ?? .white
                            }
                        }
                    }

                    Section(header: Text("Currency")) {
                        Picker("Currency", selection: $selectedCurrency) {
                            ForEach(CurrencyManager.currencies.keys.sorted(), id: \.self) { key in
                                Text(key)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                }

                .navigationTitle("Settings")

                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Done") {
                            dismiss()
                        }
                    }
                }

                .onAppear {
                    background = Theme_Background.colors[selectedTheme] ?? .white
                }
            }
        }
    }
}
