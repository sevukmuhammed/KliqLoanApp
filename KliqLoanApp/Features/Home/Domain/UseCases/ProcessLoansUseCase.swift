//
//  ProcessLoansUseCase.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - ProcessLoansUseCase

final class ProcessLoansUseCase: ProcessLoansUseCaseProtocol {
    
    private let repository: LoanRepositoryProtocol
    
    private let strategyFactory: LoanStrategyFactoryProtocol
    
    init(repository: LoanRepositoryProtocol,
         strategyFactory: LoanStrategyFactoryProtocol) {
        self.repository = repository
        self.strategyFactory = strategyFactory
    }
    
    func execute() async throws -> [Loan] {
        var loans = try await repository.fetchLoans()
        for i in loans.indices {
            let strategy = strategyFactory.strategy(for: loans[i].type)
            strategy.process(loan: &loans[i])
        }
        return loans
    }
}
