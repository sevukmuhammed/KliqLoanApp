//
//  PersonalLoanStrategy.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - PersonalLoanStrategy

struct PersonalLoanStrategy: LoanProcessingStrategy {
    func process(loan: inout Loan) {
        if loan.status == .active {
            if loan.dueIn > 0 {
                LoanManager.adjustInterestRate(loan: &loan, by: 0.3)
            } else {
                if loan.principalAmount > 10000 {
                    LoanManager.adjustInterestRate(loan: &loan, by: 1.2)
                    LoanManager.updateStatus(loan: &loan, to: .overdue)
                } else {
                    LoanManager.adjustInterestRate(loan: &loan, by: 0.6)
                }
            }
        } else if loan.status == .overdue {
            LoanManager.adjustInterestRate(loan: &loan, by: 1.5)
            if loan.principalAmount > 20000 {
                LoanManager.updateStatus(loan: &loan, to: .default)
            }
        }
        
        LoanManager.applyCommonRules(loan: &loan)
    }
}
