//
//  AutoLoanStrategy.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - AutoLoanStrategy

struct AutoLoanStrategy: LoanProcessingStrategy {
    func process(loan: inout Loan) {
        if loan.status == .active {
            if loan.dueIn > 0 {
                LoanManager.adjustInterestRate(loan: &loan, by: 0.4)
            } else {
                LoanManager.adjustInterestRate(loan: &loan, by: 0.9)
                LoanManager.updateStatus(loan: &loan, to: .overdue)
            }
        } else if loan.status == .overdue {
            LoanManager.adjustInterestRate(loan: &loan, by: 1.8)
            if loan.principalAmount > 50000 {
                LoanManager.updateStatus(loan: &loan, to: .default)
            }
        }

        LoanManager.applyCommonRules(loan: &loan)
    }
}
