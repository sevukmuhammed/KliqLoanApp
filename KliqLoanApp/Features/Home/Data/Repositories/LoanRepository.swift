//
//  LoanRepository.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanRepository

final class LoanRepository: LoanRepositoryProtocol {
    
    private let service: LoanServiceProtocol
    
    init(service: LoanServiceProtocol) {
        self.service = service
    }
    
    func fetchLoans() async throws -> [Loan] {
        try await service.fetchLoans()
    }
    
}
