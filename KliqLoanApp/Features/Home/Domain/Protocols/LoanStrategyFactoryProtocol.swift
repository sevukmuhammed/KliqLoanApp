//
//  LoanStrategyFactoryProtocol.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanStrategyFactoryProtocol

protocol LoanStrategyFactoryProtocol {
    func strategy(for type: LoanType) -> LoanProcessingStrategy
}
