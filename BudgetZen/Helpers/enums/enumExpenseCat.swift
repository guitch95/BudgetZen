//
//  enumExpenseCat.swift
//  budget
//
//  Created by Guillaume Richard on 01/07/2026.
//

import Foundation
import SwiftUI

enum ExpenseCategory: String, CaseIterable, Identifiable {
    case autre = "Autres"
    case travail = "Travail"
    case alimentation = "Alimentation"
    case loisirs = "Loisirs"
    
    var id: ExpenseCategory { self }
    
    var background: Color {
        switch self {
        case .autre:
                .purple
        case .travail:
                .blue
        case .alimentation:
                .green
        case .loisirs:
                .orange
        }
    }
    
    var icon: String {
        switch self {
        case .autre:
            "dollarsign"
        case .travail:
            "case.fill"
        case .alimentation:
            "fork.knife"
        case .loisirs:
            "gamecontroller.fill"
        }
        
    }
}
