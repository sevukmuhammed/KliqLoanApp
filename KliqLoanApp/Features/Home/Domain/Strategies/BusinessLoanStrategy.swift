//
//  BusinessLoanStrategy.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - BusinessLoanStrategy

struct BusinessLoanStrategy: LoanProcessingStrategy {
    func process(loan: inout Loan) {
        if loan.status == .active {
            if loan.dueIn > 0 {
                LoanManager.adjustInterestRate(loan: &loan, by: 0.5)
            } else {
                LoanManager.adjustInterestRate(loan: &loan, by: 1.0)
                LoanManager.updateStatus(loan: &loan, to: .overdue)
            }
        } else if loan.status == .overdue {
            LoanManager.adjustInterestRate(loan: &loan, by: 2.0)
            if loan.principalAmount > 100000 {
                LoanManager.updateStatus(loan: &loan, to: .default)
            }
        }
        LoanManager.applyCommonRules(loan: &loan)
    }
}
