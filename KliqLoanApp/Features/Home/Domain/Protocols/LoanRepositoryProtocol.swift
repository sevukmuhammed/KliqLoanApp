//
//  LoanRepositoryProtocol.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanRepositoryProtocol

protocol LoanRepositoryProtocol {
    func fetchLoans() async throws -> [Loan]
}
