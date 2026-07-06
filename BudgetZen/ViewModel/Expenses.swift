//
//  Expenses.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import Foundation

@Observable
class Expenses {
    //    var items = [Expense]()
    var arrOfExpenses: [Expense] = [
        Expense(
            title: "Courses",
            type: .depense,
            amount: 100.00,
            categorie: .alimentation,
            date: .now
        ),
        Expense(
            title: "Cinéma",
            type: .depense,
            amount: 10.00,
            categorie: .loisirs,
            date: Calendar.current.date(byAdding: .day, value: -4, to: .now)!
        ),
        Expense(
            title: "Salaire",
            type: .revenu,
            amount: 3000.00,
            categorie: .travail,
            date: Calendar.current.date(byAdding: .day, value: -3, to: .now)!
        ),
        Expense(
            title: "Carrefour",
            type: .depense,
            amount: 20,
            categorie: .alimentation,
            date: Calendar.current.date(byAdding: .day, value: -1, to: .now)!
        ),
    ]

    static var MockData = [
        Expense(
            title: "Courses",
            type: .depense,
            amount: 100.00,
            categorie: .alimentation,
            date: .now
        )
    ]

    var revenueItem: [Expense] {
        arrOfExpenses.filter { $0.type == ExpenseType.revenu }
    }
    var depenseItem: [Expense] {
        arrOfExpenses.filter { $0.type == ExpenseType.depense }
    }

    var alimentationCategory: [Expense] {
        arrOfExpenses.filter { $0.categorie == ExpenseCategory.alimentation }
    }

    func search(_ list: [Expense], for searchTerm: String) -> [Expense] {
        list.filter { expense in
            expense.title.localizedCaseInsensitiveContains(searchTerm)
        }
    }

    func sort(_ list: [Expense], ordre: Triage) -> [Expense] {
        switch ordre {
        case .alphabetique:
            list
                .sorted {
                    $0.title.localizedCompare($1.title) == .orderedAscending
                }
        case .amount:
            list.sorted { $0.amount > $1.amount }
        }
    }

}
