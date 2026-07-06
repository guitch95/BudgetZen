//
//  ChartView.swift
//  budget
//
//  Created by Guillaume Richard on 30/06/2026.
//

import Charts
import SwiftUI

struct ChartView: View {
    @Environment(Expenses.self) var vm
    var type: ExpenseType
    private var items: [Expense] {
        switch type {
        case .revenu:  vm.revenueItem
        case .depense: vm.depenseItem
        }
    }
    
    var data: [(category: ExpenseCategory, amount: Double)] {
        ExpenseCategory.categories(for: type).map { category in
            let total = items.filter{$0.categorie == category}.reduce(0){
                $0 + $1.amount
            }
            return(category: category, amount: total)
        }
    }
    
    var body: some View {
        VStack(spacing: 20){
            Chart {
                ForEach(
                    data, id: \.category
                ) { expense in
                    SectorMark(
                        angle: .value("Amount", expense.amount),
                        innerRadius: .ratio(0.618),
                        angularInset: 2,
                        
                    )
                    .foregroundStyle(expense.category.background)
                    .cornerRadius(6)
                    
                }
            }
            .frame(width: 175, height: 175)
            .frame(maxWidth: .infinity)
            HStack(alignment: .center, spacing: 10) {
                ForEach(ExpenseCategory.categories(for: type)) { category in
                    Label(
                        category.rawValue,
                        systemImage: "circle.fill"
                    )
                        .font(.footnote)
                        .foregroundStyle(category.background)
                }
            }
        }
    }
}

#Preview {
    ChartView(type: .depense)
        .environment(Expenses())
}
