//
//  ConseilsView.swift
//  budget
//
//  Created by Guillaume Richard on 30/06/2026.
//

import SwiftUI

struct ConseilsView: View {
    @Environment(Expenses.self) private var vm

    var totalAmountDepense: Double {
        vm.depenseItem.reduce(0) { $0 + $1.amount }
    }
    var totalAmountRevenue: Double {
        vm.revenueItem.reduce(0) { $0 + $1.amount }
    }
    var moyenneDépense: Double {
            vm.depenseItem.reduce(0) {
                $0 + $1.amount
            } / Double(vm.depenseItem.count)
    }

    var totalAmount: Double {
        totalAmountRevenue - totalAmountDepense
    }

    var plusFrequenteCategorie: ExpenseCategory? {
        Dictionary(grouping: vm.depenseItem, by: { $0.categorie })
            .mapValues(\.count).max(by: { $0.value < $1.value })?.key
    }

    var maxRevenu: Expense? {
        vm.revenueItem.max(by: { $0.amount < $1.amount })
    }
    var maxDepense: Expense? {
        vm.depenseItem.max(by: { $0.amount < $1.amount })

    }
    var messageAccueil: String {
        if vm.arrOfExpenses.isEmpty {
            "Ajoutez une première transaction."
        } else {
            switch totalAmount {
            case 0: "Votre budget est équilibré."
            case 0...: "Votre budget est positif."
            case ...0: "Attention, vos dépenses dépassent vos revenus."
            default:
                ""
            }
        }
    }

    var messageConseils: String {
        if vm.depenseItem.count > 10 {
            "Vous avez un grand nombre de dépense essayer de les réduire cette semaine"
        } else if vm.arrOfExpenses.isEmpty {
            ""
        } else {
            "Votre nombre de dépense est correct. Continuez comme ça."
        }
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading) {
                    HStack {
                        if let amount = maxRevenu?.amount {
                            Text("Votre plus grand revenu: \(Text("\(amount, specifier: "%.2f")").bold())€.")
                        }
                    }
                    HStack {
                        if let amount = maxDepense?.amount {
                            Text("Votre plus grande dépense: \(Text("\(amount, specifier: "%.2f")").bold())€.")
                        }
                    }
                    
                    HStack {
                        if !vm.depenseItem.isEmpty {
                            Text(
                                "Votre moyenne de dépense: \(Text(" \(moyenneDépense, specifier: "%.2f")").bold())€."
                            )
                        }
                    }
                    HStack {
                        if let category = plusFrequenteCategorie {
                            Text("Votre catégorie la plus utilisée: \(Text("\(category.rawValue)").bold()).")
                        }
                    }
                }

                VStack(alignment: .leading) {
                    Text("Notre avis")
                        .font(.title)
                        .bold()
                    Text(messageAccueil)
                    Text(messageConseils)

                }
                Spacer()

            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .navigationTitle("Récap et Conseils")
        }
    }

}

#Preview {
    ConseilsView()
        .environment(Expenses())
}
