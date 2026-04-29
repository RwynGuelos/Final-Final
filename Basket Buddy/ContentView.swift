//
//  ContentView.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-27.
//

//import SwiftUI
//
//struct ContentView: View {
//
//    @State private var plans: [Basket_Plan] = []
//
//    @State private var showAddItem = false
//    @State private var showSettings = false
//
//    @State private var background: Color = .white
//    @State private var selectedTheme = "Light"
//    @State private var selectedDate = Date()
//
//    @State private var budget: Double = 50
//    @State private var selectedCurrency = "CAD"
//
//    // MARK: Helpers
//
//    var currencySymbol: String {
//        CurrencyHelper.symbol(for: selectedCurrency)
//    }
//
//    var currentPlanIndex: Int? {
//        plans.firstIndex {
//            Calendar.current.isDate($0.date, inSameDayAs: selectedDate)
//        }
//    }
//
//    var total: Double {
//        guard let index = currentPlanIndex else { return 0 }
//        return plans[index].items.reduce(0) { $0 + $1.price }
//    }
//
//    // MARK: UI
//
//    var body: some View {
//
//        NavigationStack {
//
//            ZStack {
//                background.ignoresSafeArea()
//
//                VStack(spacing: 12) {
//
//                    DatePicker("Select Date", selection: $selectedDate, displayedComponents: .date)
//                        .padding()
//
//                    if let index = currentPlanIndex {
//
//                        List {
//                            Section(plans[index].title) {
//
//                                ForEach(plans[index].items) { item in
//                                    HStack {
//                                        Text(item.name)
//                                        Spacer()
//                                        Text("\(currencySymbol)\(item.price, specifier: "%.2f") \(selectedCurrency)")
//                                            .foregroundColor(.secondary)
//                                    }
//                                }
//                                .onDelete { plans[index].items.remove(atOffsets: $0) }
//                            }
//                        }
//                        .scrollContentBackground(.hidden)
//
//                    } else {
//                        Spacer()
//                        Text("No items for this date")
//                            .foregroundColor(.gray)
//                        Spacer()
//                    }
//
//                    // Budget
//                    HStack {
//                        Text("Budget:")
//                        Spacer()
//                        TextField("Enter", value: $budget, format: .number)
//                            .keyboardType(.decimalPad)
//                            .multilineTextAlignment(.trailing)
//                    }
//                    .padding(.horizontal)
//
//                    // Total
//                    Text("Total: \(currencySymbol)\(total, specifier: "%.2f") \(selectedCurrency)")
//                        .font(.headline)
//
//                    // Remaining
//                    let remaining = budget - total
//
//                    Text("Remaining: \(currencySymbol)\(remaining, specifier: "%.2f") \(selectedCurrency)")
//                        .foregroundColor(remaining < 0 ? .red : .green)
//                        .padding(.bottom, 10)
//                }
//            }
//
//            .navigationTitle("Basket Buddy")
//
//            .toolbar {
//
//                ToolbarItem(placement: .topBarLeading) {
//                    Button {
//                        showSettings = true
//                    } label: {
//                        Image(systemName: "gearshape.fill")
//                    }
//                }
//
//                ToolbarItem(placement: .topBarTrailing) {
//                    Button {
//                        showAddItem = true
//                    } label: {
//                        Image(systemName: "plus.circle.fill")
//                    }
//                }
//            }
//
//            .sheet(isPresented: $showAddItem) {
//                Add_New_Item(
//                    plans: $plans,
//                    selectedDate: selectedDate,
//                    currencyCode: selectedCurrency
//                )
//            }
//
//            .sheet(isPresented: $showSettings) {
//                Settings_View(
//                    selectedTheme: $selectedTheme,
//                    background: $background,
//                    selectedCurrency: $selectedCurrency
//                )
//            }
//        }
//    }
//}
//#Preview {
//    ContentView()
//}


import SwiftUI

struct ContentView: View {

    @State private var plans: [Basket_Plan] = []

    @State private var showAddItem = false
    @State private var showSettings = false

    @State private var background: Color = .white
    @State private var selectedTheme = "Light"
    @State private var selectedDate = Date()

    @State private var budget: Double = 50
    @State private var selectedCurrency = "CAD"

    // MARK: - Helpers

    var currency: Currency {
        CurrencyManager.currencies[selectedCurrency]!
    }

    func convert(_ amount: Double) -> Double {
        amount * currency.rate
    }

    var currentPlanIndex: Int? {
        plans.firstIndex {
            Calendar.current.isDate($0.date, inSameDayAs: selectedDate)
        }
    }

    var total: Double {
        guard let index = currentPlanIndex else { return 0 }
        return plans[index].items.reduce(0) { $0 + $1.price }
    }

    // MARK: - UI

    var body: some View {

        NavigationStack {

            ZStack {
                background.ignoresSafeArea()

                VStack(spacing: 12) {

                    DatePicker("Select Date", selection: $selectedDate, displayedComponents: .date)
                        .padding()

                    // ITEMS
                    if let index = currentPlanIndex {

                        List {
                            Section(plans[index].title) {

                                ForEach(plans[index].items) { item in
                                    HStack {
                                        Text(item.name)
                                        Spacer()
                                        Text("\(currency.symbol)\(convert(item.price), specifier: "%.2f") \(currency.code)")
                                            .foregroundColor(.secondary)
                                    }
                                }
                                .onDelete { plans[index].items.remove(atOffsets: $0) }
                            }
                        }
                        .scrollContentBackground(.hidden)

                    } else {
                        Spacer()
                        Text("No items for this date")
                            .foregroundColor(.gray)
                        Spacer()
                    }

                    // BUDGET INPUT
                    HStack {
                        Text("Budget:")
                        Spacer()
                        TextField("Enter", value: $budget, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                    .padding(.horizontal)

                    // TOTAL
                    Text("Total: \(currency.symbol)\(convert(total), specifier: "%.2f") \(currency.code)")
                        .font(.headline)

                    // REMAINING
                    let remaining = budget - total

                    Text("Remaining: \(currency.symbol)\(convert(remaining), specifier: "%.2f") \(currency.code)")
                        .foregroundColor(remaining < 0 ? .red : .green)
                        .padding(.bottom, 10)
                }
            }

            .navigationTitle("Basket Buddy")

            .toolbar {

                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddItem = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }

            .sheet(isPresented: $showAddItem) {
                Add_New_Item(
                    plans: $plans,
                    selectedDate: selectedDate,
                    currencyCode: selectedCurrency
                )
            }

            .sheet(isPresented: $showSettings) {
                Settings_View(
                    selectedTheme: $selectedTheme,
                    background: $background,
                    selectedCurrency: $selectedCurrency
                )
            }
        }
    }
}
