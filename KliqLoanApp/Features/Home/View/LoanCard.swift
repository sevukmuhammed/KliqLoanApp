//
//  LoanCard.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import SwiftUI

// MARK: - LoanCard

struct LoanCard: View {
    let loan: Loan
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            headerRow
            amountRow
            dueRow
        }
        .padding(16)
        .background(ColorProvider.cardBackground)
        .cornerRadius(12)
        .shadow(color: ColorProvider.cardShadow, radius: 6, x: 0, y: 2)
    }
}

// MARK: - Color Helpers

private extension LoanCard {
    var dueColor: Color {
        if loan.dueIn > 0 {
            return ColorProvider.statusActive
        } else if loan.dueIn == 0 {
            return ColorProvider.statusOverdue
        } else {
            return ColorProvider.statusDefault
        }
    }

    func badgeColor(for status: LoanStatus) -> Color {
        switch status {
        case .active: return ColorProvider.statusActive
        case .overdue: return ColorProvider.statusOverdue
        case .default: return ColorProvider.statusDefault
        case .paid: return ColorProvider.statusPaid
        }
    }

    func badgeColor(for type: LoanType) -> Color {
        switch type {
        case .personal: return ColorProvider.typePersonal
        case .mortgage: return ColorProvider.typeMortgage
        case .auto: return ColorProvider.typeAuto
        case .business: return ColorProvider.typeBusiness
        }
    }
}

// MARK: - Subviews

private extension LoanCard {
    var headerRow: some View {
        HStack {
            Text(loan.name)
                .font(FontProvider.cardTitle)
                .foregroundStyle(ColorProvider.textPrimary)
            BadgeView(text: loan.type.rawValue.uppercased(), color: badgeColor(for: loan.type))
            
            Spacer()
            
            BadgeView(text: loan.status.rawValue.uppercased(), color: badgeColor(for: loan.status))
        }
    }
    
    var amountRow: some View {
        HStack(spacing: 12) {
            Text(loan.formattedAmount)
                .font(FontProvider.subheading)
                .foregroundStyle(ColorProvider.textPrimary)

            Text(loan.formattedRate)
                .font(FontProvider.caption)
                .foregroundStyle(ColorProvider.textSecondary)
        }
    }
    
    var dueRow: some View {
        Text(loan.dueText)
            .font(FontProvider.caption)
            .foregroundStyle(dueColor)
    }
}

