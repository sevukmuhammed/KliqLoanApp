//
//  LoginViewModel.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - LoginField
enum LoginField: Hashable, CaseIterable {
    case email
    case password
}

//MARK: - LoginViewModel
final class LoginViewModel: BaseViewModel {
    @Published var email: String = ""
    @Published var password: String = ""
    
    @Published var emailValidation: ValidationResult = .none
    @Published var passwordValidation: ValidationResult = .none
    
    private let authService: AuthServiceProtocol
    private let emailRules: [ValidationRule] = [
        RequiredRule(message: "Email is required"),
        EmailRule()
    ]
    private let passwordRules: [ValidationRule] = [
        RequiredRule(message: "Password is required"),
        MinLengthRule(minLength: 6)
    ]
    
    init(authService: AuthServiceProtocol) {
        self.authService = authService
        super.init()
    }
    
    // MARK: - Focus Chain
    func nextField(after field: LoginField) -> LoginField? {
        let all = LoginField.allCases
        guard let index = all.firstIndex(of: field),
                index + 1 < all.count else { return nil }
        return all[index + 1]
    }
    
    // MARK: - Validation
    func validateField(_ field: LoginField) {
        switch field {
        case .email:
            emailValidation = ValidationProvider.validate(email, rules: emailRules)
        case .password:
            passwordValidation = ValidationProvider.validate(password, rules: passwordRules)
        }
    }
    
    // MARK: - Actions
    func signIn() {
        LoginField.allCases.forEach { validateField($0) }
        guard emailValidation.isValid, passwordValidation.isValid else { return }
        performTask { [weak self] in
            guard let self else { return }
            
            try await self.authService.login(email: self.email, password: self.password)
        }
    }
}


