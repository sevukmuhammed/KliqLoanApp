//
//  LoanService.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanService

final class LoanService: LoanServiceProtocol {
    func fetchLoans() async throws -> [Loan] {
        try await Task.sleep(nanoseconds: 2_000_000_000)
        guard let url = Bundle.main.url(forResource: "loans", withExtension: "json") else {
            throw LoanServiceError.fileNotFound
        }
        
        let data = try Data(contentsOf: url)
        do {
            return try JSONDecoder().decode([Loan].self, from: data)
        } catch {
            throw LoanServiceError.decodingFailed
        }
    }
}


// MARK: - LoanServiceError

enum LoanServiceError: LocalizedError {
    case fileNotFound
    case decodingFailed
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Failed to load loan data"
        case .decodingFailed:
            return "Failed to decode loan data"
        }
    }
}
