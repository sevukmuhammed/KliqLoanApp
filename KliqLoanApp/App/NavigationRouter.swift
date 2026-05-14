//
//  NavigationRouter.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import SwiftUI

//MARK: - Route
enum Route: Hashable, Identifiable {
    case loanDetail(Loan)
    
    var id: String { String(describing: self) }
    
    // MARK: - View Mapping
    @MainActor @ViewBuilder
    var destination: some View {
        switch self {
        case .loanDetail(let loan):
            LoanDetailView(viewModel: LoanDetailComposer.compose(loan: loan))
        }
    }
    
    @MainActor @ViewBuilder
    var modalDestination: some View {
        NavigationStack {
            destination
        }
    }
}

// MARK: - PresentationStyle
enum PresentationStyle {
    case push
    case sheet
    case fullScreenCover
}


// MARK: - NavigationRouter
@MainActor
final class NavigationRouter: ObservableObject {
    
    // MARK: - Navigation State
    @Published var path = NavigationPath()
    @Published var presentedSheet: Route?
    @Published var presentedFullScreenCover: Route?
    
    // MARK: - Completion Handlers
    private var completions: [Route: Any] = [:]
    
    // MARK: - Push Navigation
    private var isNavigating: Bool = false
    
    func push(_ route: Route) {
        guard !isNavigating else { return }
        isNavigating = true
        path.append(route)
        Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            isNavigating = false
        }
    }
    
    // MARK: - Pop
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    // MARK: - Pop To Root
    func popToRoot() {
        path = NavigationPath()
        completions.removeAll()
    }
    
    // MARK: - Modal Presentation
    func present(_ route: Route, style: PresentationStyle = .sheet) {
        switch style {
        case .push:
            push(route)
        case .sheet:
            presentedSheet = route
        case .fullScreenCover:
            presentedFullScreenCover = route
        }
    }
    // MARK: - Dismiss
    func dismiss() {
        presentedSheet = nil
        presentedFullScreenCover = nil
    }
    
    // MARK: - Data Returning
    func onDataReceived<T>(from route: Route, handler: @escaping (T) -> Void) {
        completions[route] = handler
    }

    func complete<T>(with data: T, for route: Route) {
        if let handler = completions[route] as? (T) -> Void {
            handler(data)
        }
        completions.removeValue(forKey: route)
    }

    // MARK: - Cleanup
    func cancelResult(for route: Route) {
        completions.removeValue(forKey: route)
    }
}
