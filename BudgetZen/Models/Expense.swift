//
//  Expense.swift
//  budget
//
//  Created by Guillaume Richard on 29/06/2026.
//

import Foundation
import SwiftUI

struct Expense: Identifiable {
    var id = UUID()
    var title: String
    var type: ExpenseType
    var amount: Double
    var categorie: ExpenseCategory
    var date: Date

}
