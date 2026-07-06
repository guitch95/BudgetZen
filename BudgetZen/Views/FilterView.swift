//
//  FilterView.swift
//  budget
//
//  Created by Guillaume Richard on 30/06/2026.
//

import SwiftUI

struct FilterView: View {
    @Environment(Expenses.self) var vm
    @State private var type: ExpenseType = .revenu
    @State private var triage: Triage = .alphabetique
    @State private var searchText = ""
    var filteredExpense: [Expense] {
        var result: [Expense]
        switch type {
        case .revenu:
            result = vm.revenueItem
        case .depense:
            result = vm.depenseItem
        }
        result = vm.search(result, for: searchText)
        result = vm.sort(result, ordre: triage)
        return result
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    Picker("", selection: $type) {
                        ForEach(ExpenseType.allCases) { expense in
                            Text(expense.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.bottom, 10)
                    if searchText.isEmpty {
                        ContentUnavailableView(
                            "Rechercher Transactions",
                            systemImage: "magnifyingglass"
                        )
                        .padding(.top, 30)
                    } else {
                        ForEach(filteredExpense) { expense in
                            CardTransactionView(expense: expense)
                        }
                    }
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker(
                            "",
                            selection: $triage.animation()
                        ) {
                            ForEach(Triage.allCases) { tri in
                                Label(
                                    tri.rawValue.capitalized,
                                    systemImage: tri.icon
                                )
                                .tag(tri)
                            }
                        }
                        
                    } label: {
                        Label("Trier", systemImage: "arrow.up.arrow.down")
                    }
                }
            }
            .searchable(text: $searchText)
            .searchPresentationToolbarBehavior(.avoidHidingContent)
            .navigationTitle("Rechercher")
            .background(.gray.opacity(0.1))
        }
    }

}

#Preview {
    FilterView()
        .environment(Expenses())
}
