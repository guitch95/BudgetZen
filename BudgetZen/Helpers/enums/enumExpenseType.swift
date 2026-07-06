//
//  enumExpenseType.swift
//  budget
//
//  Created by Guillaume Richard on 01/07/2026.
//

import Foundation

enum ExpenseType: String, CaseIterable, Identifiable {
    case revenu = "Revenues"
    case depense = "Dépenses"
    
    var id: ExpenseType { self }
}
