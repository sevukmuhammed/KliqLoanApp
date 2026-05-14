//
//  AuthService.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - AuthService

final class AuthService: AuthServiceProtocol {
    
    private let sessionManager: SessionManager
    
    init(sessionManager: SessionManager) {
        self.sessionManager = sessionManager
    }
    
    func login(email: String, password: String) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        await sessionManager.saveSession()
    }
    
    func logout() async {
        await sessionManager.clearSession()
    }
    
}
