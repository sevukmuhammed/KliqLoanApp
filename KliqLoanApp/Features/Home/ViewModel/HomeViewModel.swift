//
//  HomeViewModel.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanFilter
enum LoanFilter: String, CaseIterable {
    case all = "All"
    case active = "Active"
    case overdue = "Overdue"
    case defaulted = "Default"
    case paid = "Paid"
}


// MARK: - HomeViewModel

final class HomeViewModel: BaseViewModel {
    
    @Published private var allLoans: [Loan] = []
    
    @Published var selectedFilter: LoanFilter = .all
    
    private let processLoansUseCase: ProcessLoansUseCaseProtocol
    private let authService: AuthServiceProtocol
    
    init(processLoansUseCase: ProcessLoansUseCaseProtocol,
         authService: AuthServiceProtocol) {
        self.processLoansUseCase = processLoansUseCase
        self.authService = authService
        super.init()
    }
    
    // MARK: - Computed Properties
    
    var filteredLoans: [Loan] {
        switch selectedFilter {
        case .all: return allLoans
        case .active: return allLoans.filter { $0.status == .active }
        case .overdue: return allLoans.filter { $0.status == .overdue }
        case .defaulted: return allLoans.filter { $0.status == .default }
        case .paid: return allLoans.filter { $0.status == .paid }
        }
    }
    
    var totalAmount: Double {
        filteredLoans.reduce(0) { $0 + $1.principalAmount }
    }
    
    var averageRate: Double {
        guard !filteredLoans.isEmpty else { return 0 }
        return filteredLoans.reduce(0) { $0 + $1.interestRate } / Double(filteredLoans.count)
    }
    
    var formattedTotalAmount: String {
        "$\(String(format: "%.0f", totalAmount))"
    }

    var loanCountText: String {
        "\(filteredLoans.count) loans in portfolio"
    }

    var averageRateText: String {
        "Avg. interest rate: \(String(format: "%.2f", averageRate))%"
    }
    
    // MARK: - Actions
    
    private func fetchLoans() async throws {
        let loans = try await processLoansUseCase.execute()
        allLoans = loans
    }
    
    func loadLoans() {
        performTask { [weak self] in
            guard let self else { return }
            try await self.fetchLoans()
        }
    }
    
    func refreshLoans() async {
        await performTask(showLoading: false) { [weak self] in
            guard let self else { return }
            try await self.fetchLoans()
        }.value
    }
    
    func logout() {
        performTask(showLoading: false) { [weak self] in
            guard let self else { return }
            await self.authService.logout()
        }
    }
    // MARK: - Handle From Detail
    func handleNoteReceived(for loan: Loan, note: String) {
        print("Handled Note \(loan.name): \(note)")
    }
}
