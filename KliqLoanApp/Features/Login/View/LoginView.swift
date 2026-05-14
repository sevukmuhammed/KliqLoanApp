//
//  LoginView.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

// MARK: - LoginView

struct LoginView: View {
    
    @StateObject private var viewModel = LoginComposer.compose()
    @FocusState private var focusedField: LoginField?
    
    var body: some View {
        VStack(spacing: 14) {
            Spacer()
            logoView
            emailField
            passwordField
            signInButton
            Spacer()
        }
        .offset(y: -40)
        .padding(.horizontal, 32)
        .background(ColorProvider.background)
        .navigationTitle("Kliq Loan")
        .navigationBarTitleDisplayMode(.inline)
        .onTapGesture { focusedField = nil }
        .alert("Error",
               isPresented: $viewModel.showError) {
            Button("OK") { viewModel.dismissError() }
        } message: {
            Text(viewModel.errorMessage ?? "Error")
        }
    }
}

// MARK: - Subviews
private extension LoginView {
    
    var logoView: some View {
        Image("kliq_logo")
            .resizable()
            .scaledToFit()
            .frame(height: 50)
    }
    
    var emailField: some View {
        FormField(config: FormFieldConfig(placeholder: "E-mail address",
                                          keyboardType: .emailAddress,
                                          textContentType: .emailAddress,
                                          submitLabel: .next),
                  text: $viewModel.email,
                  validation: viewModel.emailValidation,
                  isFocused: focusedField == .email,
                  onSubmit: { advanceFocus(from: .email) }
        )
        .focused($focusedField, equals: .email)
    }
    
    var passwordField: some View {
        FormField(config: FormFieldConfig(placeholder: "Password",
                                          isSecure: true,
                                          textContentType: .password,
                                          submitLabel: .done),
                  text: $viewModel.password,
                  validation: viewModel.passwordValidation,
                  isFocused: focusedField == .password,
                  onSubmit: { advanceFocus(from: .password) }
        )
        .focused($focusedField, equals: .password)
    }
    
    var signInButton: some View {
        AppButton(
            config: ButtonConfig(title: "Sign In",
                                 isLoading: viewModel.isLoading),
            action: {
                focusedField = nil
                viewModel.signIn()
            }
        )
    }
    
    func advanceFocus(from field: LoginField) {
        viewModel.validateField(field)
        if let next = viewModel.nextField(after: field) {
            focusedField = next
        } else {
            focusedField = nil
            viewModel.signIn()
        }
    }
}
