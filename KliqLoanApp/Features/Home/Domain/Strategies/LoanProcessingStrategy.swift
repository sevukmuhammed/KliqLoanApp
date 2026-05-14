//
//  LoanProcessingStrategy.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanProcessingStrategy

protocol LoanProcessingStrategy {
    func process(loan: inout Loan)
}
