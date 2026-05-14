//
//  LoanStrategyFactory.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanStrategyFactory

struct LoanStrategyFactory: LoanStrategyFactoryProtocol {
    
    func strategy(for type: LoanType) -> LoanProcessingStrategy {
        switch type {
        case .personal:
            return PersonalLoanStrategy()
        case .mortgage:
            return MortgageLoanStrategy()
        case .auto:
            return AutoLoanStrategy()
        case .business:
            return BusinessLoanStrategy()
        }
    }
}
