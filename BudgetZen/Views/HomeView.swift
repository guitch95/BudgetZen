//
//  HomeView.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import SwiftUI

struct HomeView: View {
    @Environment(Expenses.self) var vm
    @State private var showSheet = false
    @State private var type: ExpenseType = .revenu
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.1)
                    .ignoresSafeArea()
                VStack {
                    DashboardView()
                    Picker("", selection: $type) {
                        ForEach(ExpenseType.allCases) { expense in
                            Text(expense.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .padding(.bottom)
                    ListCardView(type: type)
                        .listStyle(.plain)
                }
                .navigationTitle("BudgetZen")
                .navigationSubtitle("Suivez vos revenus et dépenses au quotidien.")
                .toolbar {
                    ToolbarItem {
                        Button {
                            showSheet.toggle()
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }

            }
            .sheet(isPresented: $showSheet) {
                AddExpenseView()
                    .presentationDetents([.large])
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(Expenses())
}
