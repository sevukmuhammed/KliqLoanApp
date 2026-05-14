//
//  Loan.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoanStatus
enum LoanStatus: String, Codable, CaseIterable {
    case active
    case overdue
    case `default`
    case paid
}

// MARK: - LoanType
enum LoanType: String, Codable, CaseIterable {
    case personal
    case mortgage
    case auto
    case business
}

// MARK: - Loan

struct Loan: Codable, Identifiable, Equatable, Hashable {
    let id: UUID
    var name: String
    var principalAmount: Double
    var interestRate: Double
    var status: LoanStatus
    var dueIn: Int
    var type: LoanType
    enum CodingKeys: String, CodingKey {
        case name
        case principalAmount = "principal_amount"
        case interestRate = "interest_rate"
        case status
        case dueIn = "due_in"
        case type
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.principalAmount = try container.decode(Double.self, forKey: .principalAmount)
        self.interestRate = try container.decode(Double.self, forKey: .interestRate)
        self.status = try container.decode(LoanStatus.self, forKey: .status)
        self.dueIn = try container.decode(Int.self, forKey: .dueIn)
        self.type = try container.decode(LoanType.self, forKey: .type)
    }

    init(id: UUID = UUID(),
         name: String,
         principalAmount: Double,
         interestRate: Double,
         status: LoanStatus,
         dueIn: Int,
         type: LoanType) {
        self.id = id
        self.name = name
        self.principalAmount = principalAmount
        self.interestRate = interestRate
        self.status = status
        self.dueIn = dueIn
        self.type = type
    }
}
