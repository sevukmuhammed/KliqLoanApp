//
//  AuthServiceProtocol.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - AuthServiceProtocol

protocol AuthServiceProtocol {
    func login(email: String, password: String) async throws
    func logout() async
}
