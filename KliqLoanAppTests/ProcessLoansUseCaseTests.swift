//
//  ProcessLoansUseCaseTests.swift
//  KliqLoanAppTests
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import XCTest
@testable import KliqLoanApp

final class ProcessLoansUseCaseTests: XCTestCase {

    func test_appliesStrategyToEachLoan() async throws {
        let repo = MockLoanRepository()
        let factory = MockLoanStrategyFactory()
        factory.stubStrategy = DoubleRateStrategy()
        repo.stubLoans = [makeLoan(rate: 5.0), makeLoan(rate: 3.0)]

        let useCase = ProcessLoansUseCase(repository: repo, strategyFactory: factory)
        let result = try await useCase.execute()

        XCTAssertEqual(result[0].interestRate, 10.0, accuracy: 0.001)
        XCTAssertEqual(result[1].interestRate, 6.0, accuracy: 0.001)
    }

    func test_emptyRepository() async throws {
        let useCase = ProcessLoansUseCase(
            repository: MockLoanRepository(),
            strategyFactory: MockLoanStrategyFactory()
        )
        let result = try await useCase.execute()
        XCTAssertTrue(result.isEmpty)
    }

    func test_repositoryError_propagates() async {
        let repo = MockLoanRepository()
        repo.shouldThrowError = true
        let useCase = ProcessLoansUseCase(repository: repo, strategyFactory: MockLoanStrategyFactory())

        do {
            _ = try await useCase.execute()
            XCTFail("Should have thrown")
        } catch {
            XCTAssertTrue(error is MockError)
        }
    }
}

