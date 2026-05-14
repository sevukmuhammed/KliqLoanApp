//
//  AppButton.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

// MARK: - ButtonConfig

struct ButtonConfig {
    var title: String
    var backgroundColor: Color
    var foregroundColor: Color
    var cornerRadius: CGFloat
    var font: Font
    var isLoading: Bool
    var isDisabled: Bool
    
    init(title: String,
         backgroundColor: Color = ColorProvider.primary,
         foregroundColor: Color = ColorProvider.textOnPrimary,
         cornerRadius: CGFloat = 10,
         font: Font = FontProvider.button,
         isLoading: Bool = false,
         isDisabled: Bool = false) {
        self.title = title
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.cornerRadius = cornerRadius
        self.font = font
        self.isLoading = isLoading
        self.isDisabled = isDisabled
    }
}


// MARK: - AppButton

struct AppButton: View {
    let config: ButtonConfig
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Text(config.title)
                    .opacity(config.isLoading ? 0 : 1)
                if config.isLoading {
                    ProgressView()
                        .tint(config.foregroundColor)
                }
            }
            .font(config.font)
            .foregroundStyle(config.foregroundColor)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(config.isDisabled ? config.backgroundColor.opacity(0.5) : config.backgroundColor)
            .cornerRadius(config.cornerRadius)
        }
        .disabled(config.isDisabled || config.isLoading)
    }
}
