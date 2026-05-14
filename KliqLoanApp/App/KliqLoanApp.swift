//
//  KliqLoanApp.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

@main
struct KliqLoanApp: App {
    
    @StateObject private var sessionManager = SessionManager.shared
    
    @StateObject private var router = NavigationRouter()
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                RootView()
                .navigationDestination(for: Route.self) { route in
                    route.destination
                }
            }
            .sheet(item: $router.presentedSheet) { route in
                route.modalDestination
                    .withAppEnvironment(router: router, sessionManager: sessionManager)
            }
            .fullScreenCover(item: $router.presentedFullScreenCover) { route in
                route.modalDestination
                    .withAppEnvironment(router: router, sessionManager: sessionManager)
            }
            .withAppEnvironment(router: router, sessionManager: sessionManager)
            .onChange(of: sessionManager.isLoggedIn) { isLoggedIn in
                if !isLoggedIn {
                    router.popToRoot()
                    router.dismiss()
                }
            }
        }
    }
}
