//
//  ValidationTest.swift
//  KliqLoanAppTests
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import XCTest
@testable import KliqLoanApp

final class ValidationTests: XCTestCase {

    // MARK: - ValidationResult

    func test_validationResult_states() {
        XCTAssertFalse(ValidationResult.none.isValid)
        XCTAssertTrue(ValidationResult.success.isValid)
        XCTAssertFalse(ValidationResult.failure("err").isValid)

        XCTAssertNil(ValidationResult.success.errorMessage)
        XCTAssertEqual(ValidationResult.failure("oops").errorMessage, "oops")
    }

    // MARK: - Rules

    func test_requiredRule() {
        let rule = RequiredRule(message: "Required")
        XCTAssertEqual(rule.validate("hello"), .success)
        XCTAssertEqual(rule.validate(""), .failure("Required"))
        XCTAssertEqual(rule.validate("   "), .failure("Required"))
    }

    func test_emailRule() {
        let rule = EmailRule()
        XCTAssertTrue(rule.validate("user@example.com").isValid)
        XCTAssertTrue(rule.validate("first.last@domain.co").isValid)
        XCTAssertFalse(rule.validate("nodomain").isValid)
        XCTAssertFalse(rule.validate("user@").isValid)
    }

    func test_minLengthRule() {
        let rule = MinLengthRule(minLength: 6)
        XCTAssertTrue(rule.validate("123456").isValid)
        XCTAssertFalse(rule.validate("12345").isValid)
        XCTAssertEqual(rule.validate("abc").errorMessage, "Must be at least 6 characters")
    }

    // MARK: - Provider

    func test_provider_shortCircuitsOnFirstFailure() {
        let rules: [ValidationRule] = [
            RequiredRule(message: "Required"),
            EmailRule(message: "Bad email")
        ]
        // Empty → should fail on RequiredRule, not EmailRule
        XCTAssertEqual(ValidationProvider.validate("", rules: rules), .failure("Required"))
    }

    func test_provider_allPass() {
        let rules: [ValidationRule] = [RequiredRule(), EmailRule()]
        XCTAssertEqual(ValidationProvider.validate("user@test.com", rules: rules), .success)
    }
}

