//
//  extExpenseCagetory.swift
//  budget
//
//  Created by Guillaume Richard on 01/07/2026.
//

import Foundation


extension ExpenseCategory {
    static func categories(for type: ExpenseType) -> [ExpenseCategory] {
        switch type {
        case .revenu:
            [.travail, .autre]
        case .depense:
            [.alimentation, .autre, .loisirs]
        }
    }
}
