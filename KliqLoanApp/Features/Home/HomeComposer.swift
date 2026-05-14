//
//  HomeComposer.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import Foundation

// MARK: - HomeComposer

enum HomeComposer {
    @MainActor
    static func compose() -> HomeViewModel {
        let sessionManager = SessionManager.shared
        let authService = AuthService(sessionManager: sessionManager)
        let loanService = LoanService()
        let strategyFactory = LoanStrategyFactory()
        let repository = LoanRepository(service: loanService)
        let useCase = ProcessLoansUseCase(repository: repository, strategyFactory: strategyFactory)
        return HomeViewModel(processLoansUseCase: useCase, authService: authService)
    }
}
