//
//  FormField.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

// MARK: - FormFieldConfig

struct FormFieldConfig {
    let placeholder: String
    var keyboardType: UIKeyboardType
    var isSecure: Bool
    var textContentType: UITextContentType?
    var submitLabel: SubmitLabel
    var autocapitalization: TextInputAutocapitalization
    var axis: Axis
    var lineLimit: ClosedRange<Int>?
    
    init(placeholder: String,
         keyboardType: UIKeyboardType = .default,
         isSecure: Bool = false,
         textContentType: UITextContentType? = nil,
         submitLabel: SubmitLabel = .next,
         autocapitalization: TextInputAutocapitalization = .never,
         axis: Axis = .horizontal,
         lineLimit: ClosedRange<Int>? = nil) {
        self.placeholder = placeholder
        self.keyboardType = keyboardType
        self.isSecure = isSecure
        self.textContentType = textContentType
        self.submitLabel = submitLabel
        self.autocapitalization = autocapitalization
        self.axis = axis
        self.lineLimit = lineLimit
    }
}

// MARK: - FormField

struct FormField: View {
    let config: FormFieldConfig
    @Binding var text: String
    let validation: ValidationResult
    let isFocused: Bool
    let onSubmit: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            inputField
            errorLabel
        }
    }
}

// MARK: - Subviews

private extension FormField {
    var borderColor: Color {
        switch validation {
        case .failure:
            return ColorProvider.fieldBorderError
        case .success:
            return ColorProvider.fieldBorderSuccess
        case .none:
            return isFocused ? ColorProvider.primary : ColorProvider.fieldBorder
        }
    }
    
    @ViewBuilder
    var inputField: some View {
        Group {
            if config.isSecure {
                SecureField(config.placeholder, text: $text)
            } else {
                TextField(config.placeholder, text: $text, axis: config.axis)
                    .keyboardType(config.keyboardType)
                    .lineLimit(config.lineLimit ?? 1...1)
            }
        }
        .textContentType(config.textContentType)
        .textInputAutocapitalization(config.autocapitalization)
        .autocorrectionDisabled()
        .submitLabel(config.submitLabel)
        .onSubmit(onSubmit)
        .padding()
        .frame(minHeight: 48)
        .background(ColorProvider.cardBackground)
        .cornerRadius(8)
        .overlay(RoundedRectangle(cornerRadius: 8)
            .stroke(borderColor, lineWidth: isFocused ? 1.5 : 1)
        )
    }
    
    @ViewBuilder
    var errorLabel: some View {
        if let message = validation.errorMessage {
            Text(message)
                .font(FontProvider.caption)
                .foregroundStyle(ColorProvider.errorText)
        }
    }
}
