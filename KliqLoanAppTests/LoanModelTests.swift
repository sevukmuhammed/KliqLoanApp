//
//  LoanModelTests.swift
//  KliqLoanAppTests
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import XCTest
@testable import KliqLoanApp

final class LoanModelTests: XCTestCase {

    func test_jsonDecoding() throws {
        let json = """
        {
            "name": "Bob",
            "principal_amount": 25000,
            "interest_rate": 4.5,
            "status": "overdue",
            "due_in": -10,
            "type": "auto"
        }
        """.data(using: .utf8)!

        let loan = try JSONDecoder().decode(Loan.self, from: json)

        XCTAssertEqual(loan.name, "Bob")
        XCTAssertEqual(loan.principalAmount, 25000)
        XCTAssertEqual(loan.interestRate, 4.5)
        XCTAssertEqual(loan.status, .overdue)
        XCTAssertEqual(loan.type, .auto)
    }

    func test_eachDecodeGeneratesNewID() throws {
        let json = """
        {"name":"A","principal_amount":1000,"interest_rate":1,"status":"active","due_in":5,"type":"personal"}
        """.data(using: .utf8)!

        let first = try JSONDecoder().decode(Loan.self, from: json)
        let second = try JSONDecoder().decode(Loan.self, from: json)
        XCTAssertNotEqual(first.id, second.id)
    }

    func test_incompleteJSON_throws() {
        let json = """
        {"name":"Test","principal_amount":1000}
        """.data(using: .utf8)!

        XCTAssertThrowsError(try JSONDecoder().decode(Loan.self, from: json))
    }

    func test_displayProperties() {
        let loan = makeLoan(amount: 50000, rate: 5.25, dueIn: 30)

        XCTAssertEqual(loan.formattedAmount, "$50000")
        XCTAssertEqual(loan.formattedRate, "5.2% interest")
        XCTAssertEqual(loan.dueText, "30 days remaining")
    }

    func test_dueText_overdue() {
        XCTAssertEqual(makeLoan(dueIn: 0).dueText, "Due today")
        XCTAssertEqual(makeLoan(dueIn: -15).dueText, "15 days overdue")
    }
}

