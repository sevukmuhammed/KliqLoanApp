//
//  LoanDetailComposer.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import Foundation

// MARK: - LoanDetailComposer
enum LoanDetailComposer {

    @MainActor
    static func compose(loan: Loan) -> LoanDetailViewModel {
        LoanDetailViewModel(loan: loan)
    }
}
