//
//  LoanDetailViewModel.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import Foundation

// MARK: - LoanDetailViewModel
final class LoanDetailViewModel: BaseViewModel {
    
    // MARK: - Dependencies
    private let loan: Loan
    
    // MARK: - State
    @Published var note: String = ""
    @Published var noteValidation: ValidationResult = .none
    
    // MARK: - Validation Rules
    private let noteRules: [ValidationRule] = [
        RequiredRule(message: "Note cannot be empty")
    ]
    
    // MARK: - Init
    init(loan: Loan) {
        self.loan = loan
        super.init()
    }
    
    // MARK: - Route
    var route: Route { .loanDetail(loan) }

    // MARK: - Validation
    func validateNote() {
        noteValidation = ValidationProvider.validate(note, rules: noteRules)
    }

    var isNoteValid: Bool { noteValidation.isValid }

    // MARK: - Display Properties
    var loanName: String { loan.name }
    var loanType: String { loan.type.rawValue.capitalized }
    var loanStatus: String { loan.status.rawValue.capitalized }
    var loanTypeRaw: LoanType { loan.type }
    var loanStatusRaw: LoanStatus { loan.status }
    var formattedAmount: String { loan.formattedAmount }
    var formattedRate: String { loan.formattedRate }
    var dueText: String { loan.dueText }
}
