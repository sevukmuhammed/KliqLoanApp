//
//  LoanManager.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanManager

enum LoanManager {
    static func adjustInterestRate(loan: inout Loan, by amount: Double) {
        loan.interestRate += amount
    }

    static func updateStatus(loan: inout Loan, to status: LoanStatus) {
        loan.status = status
    }

    static func decreaseDueIn(loan: inout Loan, by amount: Int = 1) {
        loan.dueIn -= amount
    }

    static func applyCommonRules(loan: inout Loan) {
        decreaseDueIn(loan: &loan)

        if loan.dueIn < -90 && loan.status != .paid {
            updateStatus(loan: &loan, to: .default)
        }

        if loan.principalAmount <= 0 {
            updateStatus(loan: &loan, to: .paid)
        }
    }
}
