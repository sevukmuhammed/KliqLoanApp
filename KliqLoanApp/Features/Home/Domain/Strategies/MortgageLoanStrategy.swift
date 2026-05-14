//
//  MortgageLoanStrategy.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - MortgageLoanStrategy

struct MortgageLoanStrategy: LoanProcessingStrategy {
    func process(loan: inout Loan) {
        if loan.status == .active {
            if loan.dueIn > 0 {
                LoanManager.adjustInterestRate(loan: &loan, by: 0.1)
            } else {
                LoanManager.adjustInterestRate(loan: &loan, by: 0.4)
                LoanManager.updateStatus(loan: &loan, to: .overdue)
            }
        } else if loan.status == .overdue {
            LoanManager.adjustInterestRate(loan: &loan, by: 0.8)
            if loan.dueIn < -60 {
                LoanManager.updateStatus(loan: &loan, to: .default)
            }
        }
        
        LoanManager.applyCommonRules(loan: &loan)
    }
}
