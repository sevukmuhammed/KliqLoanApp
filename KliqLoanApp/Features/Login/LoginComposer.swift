//
//  LoginComposer.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoginComposer

enum LoginComposer {
    
    @MainActor
    static func compose() -> LoginViewModel {
        let sessionManager = SessionManager.shared
        let authService = AuthService(sessionManager: sessionManager)
        
        return LoginViewModel(authService: authService)
    }
}
