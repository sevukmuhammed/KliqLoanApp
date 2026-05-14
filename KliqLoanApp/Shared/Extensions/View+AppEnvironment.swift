//
//  View+AppEnvironment.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import SwiftUI

extension View {
    func withAppEnvironment(router: NavigationRouter,
                            sessionManager: SessionManager) -> some View {
        self
            .environmentObject(router)
            .environmentObject(sessionManager)
    }
}
