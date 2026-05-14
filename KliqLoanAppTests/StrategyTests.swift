//
//  StrategyTests.swift
//  KliqLoanAppTests
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import XCTest
@testable import KliqLoanApp

final class LoanManagerTests: XCTestCase {

    func test_adjustInterestRate() {
        var loan = makeLoan(rate: 5.0)
        LoanManager.adjustInterestRate(loan: &loan, by: 1.5)
        XCTAssertEqual(loan.interestRate, 6.5, accuracy: 0.001)
    }

    func test_commonRules_decreasesDueIn() {
        var loan = makeLoan(dueIn: 10)
        LoanManager.applyCommonRules(loan: &loan)
        XCTAssertEqual(loan.dueIn, 9)
    }

    func test_commonRules_90DayBoundary() {
        // -89 → becomes -90 after decrease → NOT < -90, stays overdue
        var boundary = makeLoan(status: .overdue, dueIn: -89)
        LoanManager.applyCommonRules(loan: &boundary)
        XCTAssertEqual(boundary.status, .overdue)

        // -90 → becomes -91 after decrease → < -90, becomes default
        var overLimit = makeLoan(status: .overdue, dueIn: -90)
        LoanManager.applyCommonRules(loan: &overLimit)
        XCTAssertEqual(overLimit.status, .default)
    }

    func test_commonRules_zeroPrincipal_setsPaid() {
        var loan = makeLoan(amount: 0, status: .active)
        LoanManager.applyCommonRules(loan: &loan)
        XCTAssertEqual(loan.status, .paid)
    }
}

final class PersonalLoanStrategyTests: XCTestCase {
    let strategy = PersonalLoanStrategy()

    func test_activeNotDue() {
        var loan = makeLoan(rate: 5.0, status: .active, dueIn: 30)
        strategy.process(loan: &loan)
        XCTAssertEqual(loan.interestRate, 5.3, accuracy: 0.001)
    }

    func test_activePastDue_branchesOnAmount() {
        // > 10K → +1.2% and overdue
        var highAmount = makeLoan(amount: 15000, rate: 5.0, status: .active, dueIn: -5)
        strategy.process(loan: &highAmount)
        XCTAssertEqual(highAmount.interestRate, 6.2, accuracy: 0.001)
        XCTAssertEqual(highAmount.status, .overdue)

        // <= 10K → +0.6%, stays active
        var lowAmount = makeLoan(amount: 10000, rate: 5.0, status: .active, dueIn: -5)
        strategy.process(loan: &lowAmount)
        XCTAssertEqual(lowAmount.interestRate, 5.6, accuracy: 0.001)
        XCTAssertEqual(lowAmount.status, .active)
    }

    func test_overdue_branchesOnAmount() {
        var high = makeLoan(amount: 25000, rate: 5.0, status: .overdue, dueIn: -10)
        strategy.process(loan: &high)
        XCTAssertEqual(high.status, .default)

        var low = makeLoan(amount: 20000, rate: 5.0, status: .overdue, dueIn: -10)
        strategy.process(loan: &low)
        XCTAssertEqual(low.status, .overdue)
    }
}

final class OtherStrategyTests: XCTestCase {

    func test_mortgage_useDayBasedThreshold() {
        let strategy = MortgageLoanStrategy()

        // Active past due → overdue with +0.4%
        var pastDue = makeLoan(rate: 3.0, status: .active, dueIn: -5, type: .mortgage)
        strategy.process(loan: &pastDue)
        XCTAssertEqual(pastDue.status, .overdue)
        XCTAssertEqual(pastDue.interestRate, 3.4, accuracy: 0.001)

        // Overdue: mortgage checks days (-60) not amount
        var under60 = makeLoan(status: .overdue, dueIn: -30, type: .mortgage)
        strategy.process(loan: &under60)
        XCTAssertEqual(under60.status, .overdue)

        var over60 = makeLoan(status: .overdue, dueIn: -61, type: .mortgage)
        strategy.process(loan: &over60)
        XCTAssertEqual(over60.status, .default)
    }

    func test_auto_50kThreshold() {
        let strategy = AutoLoanStrategy()

        var under = makeLoan(amount: 50000, status: .overdue, dueIn: -10, type: .auto)
        strategy.process(loan: &under)
        XCTAssertEqual(under.status, .overdue)

        var over = makeLoan(amount: 60000, status: .overdue, dueIn: -10, type: .auto)
        strategy.process(loan: &over)
        XCTAssertEqual(over.status, .default)
    }

    func test_business_100kThreshold() {
        let strategy = BusinessLoanStrategy()

        var under = makeLoan(amount: 100000, status: .overdue, dueIn: -10, type: .business)
        strategy.process(loan: &under)
        XCTAssertEqual(under.status, .overdue)

        var over = makeLoan(amount: 150000, status: .overdue, dueIn: -10, type: .business)
        strategy.process(loan: &over)
        XCTAssertEqual(over.status, .default)
    }
}

final class LoanStrategyFactoryTests: XCTestCase {

    func test_returnsCorrectStrategy() {
        let factory = LoanStrategyFactory()
        XCTAssertTrue(factory.strategy(for: .personal) is PersonalLoanStrategy)
        XCTAssertTrue(factory.strategy(for: .mortgage) is MortgageLoanStrategy)
        XCTAssertTrue(factory.strategy(for: .auto) is AutoLoanStrategy)
        XCTAssertTrue(factory.strategy(for: .business) is BusinessLoanStrategy)
    }
}

