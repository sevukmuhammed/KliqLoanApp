//
//  BadgeView.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import SwiftUI

// MARK: - BadgeView

struct BadgeView: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(FontProvider.badge)
            .foregroundStyle(ColorProvider.textOnPrimary)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(color)
            .cornerRadius(4)
            
    }
}
