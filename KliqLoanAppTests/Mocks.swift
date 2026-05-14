//
//  Mocks.swift
//  KliqLoanAppTests
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import Foundation
@testable import KliqLoanApp

// MARK: - Mocks

final class MockAuthService: AuthServiceProtocol {
    var loginCallCount = 0
    var shouldThrowError = false

    func login(email: String, password: String) async throws {
        loginCallCount += 1
        if shouldThrowError { throw MockError.loginFailed }
    }

    func logout() async {}
}

final class MockLoanRepository: LoanRepositoryProtocol {
    var stubLoans: [Loan] = []
    var shouldThrowError = false

    func fetchLoans() async throws -> [Loan] {
        if shouldThrowError { throw MockError.fetchFailed }
        return stubLoans
    }
}

final class MockProcessLoansUseCase: ProcessLoansUseCaseProtocol {
    var stubLoans: [Loan] = []
    var shouldThrowError = false

    func execute() async throws -> [Loan] {
        if shouldThrowError { throw MockError.fetchFailed }
        return stubLoans
    }
}

final class MockLoanStrategyFactory: LoanStrategyFactoryProtocol {
    var stubStrategy: LoanProcessingStrategy = NoOpStrategy()

    func strategy(for type: LoanType) -> LoanProcessingStrategy {
        stubStrategy
    }
}

struct NoOpStrategy: LoanProcessingStrategy {
    func process(loan: inout Loan) {}
}

struct DoubleRateStrategy: LoanProcessingStrategy {
    func process(loan: inout Loan) {
        loan.interestRate *= 2
    }
}

enum MockError: LocalizedError {
    case loginFailed
    case fetchFailed

    var errorDescription: String? {
        switch self {
        case .loginFailed: return "Login failed"
        case .fetchFailed: return "Fetch failed"
        }
    }
}

// MARK: - Test Helper

func makeLoan(
    name: String = "Test",
    amount: Double = 10000,
    rate: Double = 5.0,
    status: LoanStatus = .active,
    dueIn: Int = 30,
    type: LoanType = .personal
) -> Loan {
    Loan(name: name, principalAmount: amount, interestRate: rate, status: status, dueIn: dueIn, type: type)
}
