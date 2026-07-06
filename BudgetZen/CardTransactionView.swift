//
//  CardTransactionView.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import SwiftUI

struct CardTransactionView: View {
    @Environment(Expenses.self) var vm
    let expense : Expense
    var body: some View {
        VStack{
            HStack(alignment: .center) {
                Circle()
                    .fill(expense.categorie.background)
                    .frame(width: 50, height: 50)
                    .overlay {
                        Image(systemName: expense.categorie.icon)
                            .font(.title2)
                            .foregroundStyle(.white)
                    }
                
                VStack(alignment: .leading, spacing: 3){
                    Text(expense.title)
                    Text(expense.categorie.rawValue)
                    Text(
                        expense.date
                            .formatted(date: .abbreviated, time: .omitted)
                    )
                }
                .font(.caption)
                .fontWeight(.semibold)
                
                
                Spacer()
                
                Text("\(expense.amount, specifier: "%.2f") €")
                    .bold()
                
            }
            .padding()
            
        }
        .frame(height: 80)
        .frame(maxWidth: .infinity)
        .background(.white, in: .rect(cornerRadius: 20))
    }
}

#Preview {
    CardTransactionView(expense:Expense(
        title: "Courses",
        type: .depense,
        amount: 100.00,
        categorie: .alimentation,
        date: .now
    ),)
        .environment(Expenses())
}
