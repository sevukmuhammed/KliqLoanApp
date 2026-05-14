//
//  ColorProvider.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

enum ColorProvider {
    // MARK: - Brand
    static let primary = Color(red: 0.13, green: 0.17, blue: 0.27)

    // MARK: - Background
    static let background = Color(red: 0.95, green: 0.95, blue: 0.97)
    static let cardBackground = Color.white

    // MARK: - Text
    static let textPrimary = Color(red: 0.15, green: 0.15, blue: 0.20)
    static let textSecondary = Color.gray
    static let textOnPrimary = Color.white

    // MARK: - Status
    static let statusActive = Color(red: 0.18, green: 0.72, blue: 0.45)
    static let statusOverdue = Color(red: 0.95, green: 0.62, blue: 0.15)
    static let statusDefault = Color(red: 0.90, green: 0.22, blue: 0.21)
    static let statusPaid = Color(red: 0.55, green: 0.55, blue: 0.58)

    // MARK: - Loan Type
    static let typePersonal = Color(red: 0.13, green: 0.17, blue: 0.27)
    static let typeMortgage = Color(red: 0.16, green: 0.50, blue: 0.73)
    static let typeAuto = Color(red: 0.20, green: 0.60, blue: 0.56)
    static let typeBusiness = Color(red: 0.58, green: 0.34, blue: 0.14)

    // MARK: - Shadow
    static let cardShadow = Color.black.opacity(0.06)

    // MARK: - Form
    static let fieldBorder = Color.gray.opacity(0.4)
    static let fieldBorderError = statusDefault
    static let fieldBorderSuccess = statusActive
    static let errorText = statusDefault
}
