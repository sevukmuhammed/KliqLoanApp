//
//  Validator.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - ValidationResult

enum ValidationResult: Equatable {
    case none
    case success
    case failure(String)
    
    var isValid: Bool {
        if case .success = self { return true }
        return false
    }
    
    var errorMessage: String? {
        if case .failure(let message) = self { return message }
        return nil
    }
}

// MARK: - ValidationRule

protocol ValidationRule {
    func validate(_ value: String) -> ValidationResult
}

// MARK: - RequiredRule

struct RequiredRule: ValidationRule {
    let message: String
    
    init(message: String = "This field is required") {
        self.message = message
    }
    
    func validate(_ value: String) -> ValidationResult {
        value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        ? .failure(message) : .success
    }
}

// MARK: - EmailRule

struct EmailRule: ValidationRule {
    let message: String
    
    init(message: String = "Please enter a valid email address") {
        self.message = message
    }
    
    func validate(_ value: String) -> ValidationResult {
        let pattern = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", pattern)
        return predicate.evaluate(with: value) ? .success : .failure(message)
    }
}

// MARK: - MinLengthRule

struct MinLengthRule: ValidationRule {
    let minLength: Int
    let message: String
    
    init(minLength: Int, message: String? = nil) {
        self.minLength = minLength
        self.message = message ?? "Must be at least \(minLength) characters"
    }
    
    func validate(_ value: String) -> ValidationResult {
        value.count >= minLength ? .success : .failure(message)
    }
}

// MARK: - ValidationProvider

enum ValidationProvider {
    static func validate(_ value: String, rules: [ValidationRule]) -> ValidationResult {
        for rule in rules {
            let result = rule.validate(value)
            if !result.isValid { return result }
        }
        return .success
    }
}
