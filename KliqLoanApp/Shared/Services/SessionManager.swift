//
//  SessionManager.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - SessionManager

@MainActor
final class SessionManager: ObservableObject {
    
    static let shared = SessionManager()
    
    @Published var isLoggedIn: Bool
    
    private enum Key {
        static let isLoggedIn = "session.isLoggedIn"
    }
    
    private let defaults: UserDefaults
    
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.isLoggedIn = defaults.bool(forKey: Key.isLoggedIn)
    }
    
    func saveSession() {
        defaults.set(true, forKey: Key.isLoggedIn)
        isLoggedIn = true
    }
    
    func clearSession() {
        defaults.removeObject(forKey: Key.isLoggedIn)
        isLoggedIn = false
    }
}
