//
//  EnumSortCases.swift
//  budget
//
//  Created by Guillaume Richard on 30/06/2026.
//

import Foundation

enum Triage: String, CaseIterable, Identifiable{
    case alphabetique = "Ordre Alphabétique"
    case amount = "Montant"
    
    var id: Triage {self}
    
    var icon : String {
        switch self {
        case .alphabetique:
            "textformat.size"
        case .amount:
            "numbers"
        }
    }
}
