//
//  StatisticsView.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import SwiftUI
import Charts

struct StatisticsView: View {
    @Environment(Expenses.self) var vm
    @State private var type: ExpenseType = .revenu
    var body: some View {
        NavigationStack {
        ZStack {
            Color.gray.opacity(0.1)
                .ignoresSafeArea()
                VStack {
                    ChartView(type: type)
                        .padding(.bottom, 10)
                    
                    Picker("Sélection transaction", selection: $type) {
                        ForEach(ExpenseType.allCases) { expense in
                            Text(expense.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .padding(.bottom)
                    
                    ListCardView(type: type)
                        .animation(.bouncy, value: type)
                        .listStyle(.plain)
                }
                .padding()
                .navigationTitle(type == .depense ? "Dépenses" : "Revenus")
            }
        }
    }
}

#Preview {
    StatisticsView()
        .environment(Expenses())
}
