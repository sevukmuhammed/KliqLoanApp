//
//  Loan+Display.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import Foundation

// MARK: - Loan Display Helpers

extension Loan {
    var formattedAmount: String {
        "$\(String(format: "%.0f", principalAmount))"
    }

    var formattedRate: String {
        "\(String(format: "%.1f", interestRate))% interest"
    }

    var dueText: String {
        if dueIn > 0 {
            return "\(dueIn) days remaining"
        } else if dueIn == 0 {
            return "Due today"
        } else {
            return "\(abs(dueIn)) days overdue"
        }
    }
}
