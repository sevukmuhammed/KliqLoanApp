//
//  ProcessLoansUseCaseProtocol.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - ProcessLoansUseCaseProtocol

protocol ProcessLoansUseCaseProtocol {
    func execute() async throws -> [Loan]
}
