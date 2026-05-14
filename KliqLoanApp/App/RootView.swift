//
//  RootView.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

// MARK: - AppState

enum AppState {
    case login
    case home
}

// MARK: - RootView

struct RootView: View {
    @EnvironmentObject private var sessionManager: SessionManager
    
    private var appState: AppState {
        sessionManager.isLoggedIn ? .home : .login
    }
    
    var body: some View {
        switch appState {
        case .login:
            LoginView()
        case .home:
            HomeView()
        }
    }
}
