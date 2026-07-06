//
//  DashboardView.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import SwiftUI

struct DashboardView: View {
    @Environment(Expenses.self) var vm
    var totalAmountRevenue: Double {
        vm.revenueItem.reduce(0) { $0 + $1.amount }
    }
    var totalAmountDepense: Double {
        vm.depenseItem.reduce(0) { $0 + $1.amount }
    }
    var totalAmount: Double {
        totalAmountRevenue - totalAmountDepense
    }
    var messageAccueil: String {
        switch totalAmount {
        case 0: "Votre budget est équilibré."
        case 0...: "Votre budget est positif."
        case ...0: "Attention, vos dépenses dépassent vos revenus."
        default:
            ""
        }
    }

    var body: some View {
        VStack {
            VStack(spacing: 30) {
                    Text("\(totalAmount, specifier: "%.2f") €")
                        .font(.title).bold()
            

                HStack {
                    HStack {
                        Image(systemName: "arrow.down.circle")
                            .font(.largeTitle)
                            .foregroundStyle(.green)
                        VStack(alignment: .leading, spacing: 5){
                            Text("Revenus")
                            Text("\(totalAmountRevenue, specifier: "%.2f") €")
                                .bold()
                        }
                    }

                    Spacer()
                    HStack {
                        Image(systemName: "arrow.up.circle")
                            .font(.largeTitle)
                            .foregroundStyle(.red)
                        VStack(alignment: .leading, spacing: 5){
                            Text("Dépenses")
                            Text("\(totalAmountDepense, specifier: "%.2f") €")
                                .bold()

                        }
                    }
                }
            }
            .padding(.horizontal)
            .frame(height: 150)
            .frame(maxWidth: .infinity)
            .background(.white, in: .rect(cornerRadius: 20))
            .padding()
            .foregroundStyle(.primary)

            Text(messageAccueil)
                .font(.callout)
                .fontWeight(.semibold)
                .padding(.bottom, 10)

        }

    }
}

#Preview {
    DashboardView()
        .environment(Expenses())
}

#Preview {
    HomeView()
        .environment(Expenses())
}
