//
//  ViewModelTests.swift
//  KliqLoanAppTests
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import XCTest
@testable import KliqLoanApp

// MARK: - BaseViewModel

@MainActor
final class BaseViewModelTests: XCTestCase {

    func test_performTask_setsLoadingSynchronously() {
        let vm = BaseViewModel()
        vm.performTask {
            try? await Task.sleep(nanoseconds: 500_000_000)
        }
        XCTAssertTrue(vm.isLoading)
    }

    func test_performTask_clearsLoadingOnCompletion() async {
        let vm = BaseViewModel()
        let task = vm.performTask {}
        await task.value
        XCTAssertFalse(vm.isLoading)
    }

    func test_performTask_catchesErrors() async {
        let vm = BaseViewModel()
        let task = vm.performTask { throw MockError.fetchFailed }
        await task.value

        XCTAssertEqual(vm.errorMessage, "Fetch failed")
        XCTAssertTrue(vm.showError)
        XCTAssertFalse(vm.isLoading)
    }

    func test_dismissError() {
        let vm = BaseViewModel()
        vm.errorMessage = "Something"
        vm.dismissError()
        XCTAssertNil(vm.errorMessage)
    }
}

// MARK: - HomeViewModel

@MainActor
final class HomeViewModelTests: XCTestCase {
    private var mockUseCase: MockProcessLoansUseCase!
    private var mockAuth: MockAuthService!
    private var vm: HomeViewModel!

    override func setUp() {
        super.setUp()
        mockUseCase = MockProcessLoansUseCase()
        mockAuth = MockAuthService()
        vm = HomeViewModel(processLoansUseCase: mockUseCase, authService: mockAuth)
    }

    func test_loadLoans() async {
        mockUseCase.stubLoans = [makeLoan(), makeLoan()]
        vm.loadLoans()
        try? await Task.sleep(nanoseconds: 100_000_000)
        XCTAssertEqual(vm.filteredLoans.count, 2)
    }

    func test_loadLoans_error() async {
        mockUseCase.shouldThrowError = true
        vm.loadLoans()
        try? await Task.sleep(nanoseconds: 100_000_000)
        XCTAssertNotNil(vm.errorMessage)
    }

    func test_refreshLoans() async {
        mockUseCase.stubLoans = [makeLoan(name: "Refreshed")]
        await vm.refreshLoans()
        XCTAssertEqual(vm.filteredLoans.first?.name, "Refreshed")
    }

    func test_filtering() async {
        mockUseCase.stubLoans = [
            makeLoan(status: .active),
            makeLoan(status: .overdue),
            makeLoan(status: .active)
        ]
        await vm.refreshLoans()

        vm.selectedFilter = .active
        XCTAssertEqual(vm.filteredLoans.count, 2)

        vm.selectedFilter = .paid
        XCTAssertTrue(vm.filteredLoans.isEmpty)

        vm.selectedFilter = .all
        XCTAssertEqual(vm.filteredLoans.count, 3)
    }

    func test_computedProperties() async {
        mockUseCase.stubLoans = [
            makeLoan(amount: 10000, rate: 4.0),
            makeLoan(amount: 20000, rate: 6.0)
        ]
        await vm.refreshLoans()

        XCTAssertEqual(vm.totalAmount, 30000, accuracy: 0.01)
        XCTAssertEqual(vm.averageRate, 5.0, accuracy: 0.01)
        XCTAssertEqual(vm.formattedTotalAmount, "$30000")
        XCTAssertEqual(vm.loanCountText, "2 loans in portfolio")
    }

    func test_averageRate_empty_isZero() {
        XCTAssertEqual(vm.averageRate, 0)
    }
}

// MARK: - LoginViewModel

@MainActor
final class LoginViewModelTests: XCTestCase {
    private var mockAuth: MockAuthService!
    private var vm: LoginViewModel!

    override func setUp() {
        super.setUp()
        mockAuth = MockAuthService()
        vm = LoginViewModel(authService: mockAuth)
    }

    func test_emailValidation() {
        vm.email = ""
        vm.validateField(.email)
        XCTAssertEqual(vm.emailValidation, .failure("Email is required"))

        vm.email = "notanemail"
        vm.validateField(.email)
        XCTAssertFalse(vm.emailValidation.isValid)

        vm.email = "user@example.com"
        vm.validateField(.email)
        XCTAssertTrue(vm.emailValidation.isValid)
    }

    func test_passwordValidation() {
        vm.password = "12345"
        vm.validateField(.password)
        XCTAssertFalse(vm.passwordValidation.isValid)

        vm.password = "123456"
        vm.validateField(.password)
        XCTAssertTrue(vm.passwordValidation.isValid)
    }

    func test_focusChain() {
        XCTAssertEqual(vm.nextField(after: .email), .password)
        XCTAssertNil(vm.nextField(after: .password))
    }

    func test_signIn_valid() async {
        vm.email = "user@test.com"
        vm.password = "password123"
        vm.signIn()
        try? await Task.sleep(nanoseconds: 100_000_000)
        XCTAssertEqual(mockAuth.loginCallCount, 1)
    }

    func test_signIn_invalid_blocksRequest() {
        vm.email = ""
        vm.password = ""
        vm.signIn()
        XCTAssertEqual(mockAuth.loginCallCount, 0)
    }

    func test_signIn_error() async {
        vm.email = "user@test.com"
        vm.password = "password123"
        mockAuth.shouldThrowError = true

        vm.signIn()
        try? await Task.sleep(nanoseconds: 100_000_000)
        XCTAssertEqual(vm.errorMessage, "Login failed")
    }
}

// MARK: - LoanDetailViewModel

@MainActor
final class LoanDetailViewModelTests: XCTestCase {

    func test_displayProperties() {
        let vm = LoanDetailViewModel(loan: makeLoan(
            name: "Alice",
            amount: 50000,
            rate: 3.5,
            status: .active,
            dueIn: 60,
            type: .mortgage
        ))

        XCTAssertEqual(vm.loanName, "Alice")
        XCTAssertEqual(vm.loanType, "Mortgage")
        XCTAssertEqual(vm.loanStatus, "Active")
        XCTAssertEqual(vm.formattedAmount, "$50000")
        XCTAssertEqual(vm.dueText, "60 days remaining")
    }

    func test_noteValidation() {
        let vm = LoanDetailViewModel(loan: makeLoan())

        vm.note = ""
        vm.validateNote()
        XCTAssertFalse(vm.isNoteValid)

        vm.note = "Payment received"
        vm.validateNote()
        XCTAssertTrue(vm.isNoteValid)
    }
}

