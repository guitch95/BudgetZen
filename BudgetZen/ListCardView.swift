//
//  ListCardView.swift
//  budget
//
//  Created by Guillaume Richard on 30/06/2026.
//

import SwiftUI

struct ListCardView: View {
    @Environment(Expenses.self) var vm
    let type: ExpenseType
    private var items: [Expense] {
        switch type {
        case .revenu: vm.revenueItem
        case .depense: vm.depenseItem
        }
    }
    var body: some View {
        List {
            ForEach(items) { expense in
                CardTransactionView(expense: expense)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .listRowInsets(
                        EdgeInsets(
                            top: 6,
                            leading: 16,
                            bottom: 6,
                            trailing: 16
                        )
                    )
            }
            .onDelete(perform: delete)
        }
    }

    // Récupération de l'offset du bon élément deu
    func delete(at offsets: IndexSet) {
        for offset in offsets {
            let expense = items[offset]
            if let realItem = vm.arrOfExpenses.firstIndex(
                where: {
                    $0.id == expense.id
                })
            {
                vm.arrOfExpenses.remove(at: realItem)
            }

        }
    }
}

#Preview {
    ListCardView(type: .revenu)
        .environment(Expenses())
}
