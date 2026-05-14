//
//  LoanServiceProtocol.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanServiceProtocol

protocol LoanServiceProtocol {
    func fetchLoans() async throws -> [Loan]
}
