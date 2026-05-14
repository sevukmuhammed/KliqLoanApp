//
//  BaseViewModel.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import Foundation

// MARK: - BaseViewModel

@MainActor
class BaseViewModel: ObservableObject {
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    var showError: Bool {
        get { errorMessage != nil }
        set { if !newValue { errorMessage = nil }}
    }
    
    // MARK: - Error Handling
    
    func handleError(_ error: Error) {
        errorMessage = error.localizedDescription
    }
    
    func dismissError() {
        errorMessage = nil
    }
    
    // MARK: - Task Management
    
    private var currentTask: Task<Void, Never>?
    
    @discardableResult
    func performTask(showLoading: Bool = true, _ task: @escaping () async throws -> Void) -> Task<Void, Never> {
        currentTask?.cancel()
        if showLoading { isLoading = true }
        errorMessage = nil
        let newTask = Task {
            do {
                try await task()
            } catch {
                if !Task.isCancelled {
                    handleError(error)
                }
            }
            if showLoading && !Task.isCancelled { isLoading = false }
        }
        currentTask = newTask
        return newTask
    }
    
    deinit {
         currentTask?.cancel()
     }
}
