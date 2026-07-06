//
//  AddView.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import SwiftUI

struct AddExpenseView: View {
    @Environment(Expenses.self) private var vm
    @Environment(\.dismiss) var dismiss
    @State private var date = Date()
    @State private var title = ""
    @State private var type: ExpenseType = .depense
    @State private var category: ExpenseCategory = .alimentation
    @State private var amount = 0.0
    

    
    let localCurrency =
    Locale.current.currency?.identifier
    ?? "USD"
    let alertTitle: String = "Veuillez remplir tous les champs."
    @State private var erreurSave = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Titre") {
                    TextField("Entrez le titre de la transaction", text: $title)
                }
                
                Section {
                    Picker("Sélectionner Type", selection: $type) {
                        ForEach(ExpenseType.allCases) {
                            Text($0.rawValue)
                        }
                    }
                    
                    Picker("Sélectionner Catégorie", selection: $category) {
                        ForEach(ExpenseCategory.categories(for: type)) {
                            Text($0.rawValue)
                        }
                    }
                    
                } header: {
                    HStack {
                        Image(systemName: "chart.bar.fill")
                        Text("Types et Catégories")
                    }
                }
                
                Section {
                    TextField(
                        "Entrez un montant",
                        value: $amount,
                        format: .currency(code: localCurrency)
                    )
                        .keyboardType(.decimalPad)
                } header: {
                    HStack {
                        Image(systemName: "dollarsign.circle.fill")
                        Text("Montant")
                    }
                }
                
                Section {
                    DatePicker(
                        "Séléctionner la date",
                        selection: $date,
                        displayedComponents: [.date]
                    )
                } header: {
                    HStack {
                        Image(systemName: "calendar.circle.fill")
                        Text("Veuillez séléctionner un date")
                    }
                }
            }
            .alert(alertTitle, isPresented: $erreurSave, actions: {
                Button("Ok") {}
            })
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        save()
                    } label: {
                        Text("Sauvegarder")
                    }
                }
            }
        }

    }
    func save() {
        guard !title.isEmpty && !String(amount).isEmpty && amount > 0 else {
            erreurSave.toggle()
            return
        }
        vm.arrOfExpenses
            .append(
                Expense(
                    title: title,
                    type: type,
                    amount: amount,
                    categorie: category,
                    date: date
                )
            )
        dismiss()
    }
}

#Preview {
    AddExpenseView()
    .environment(Expenses())
    
}
