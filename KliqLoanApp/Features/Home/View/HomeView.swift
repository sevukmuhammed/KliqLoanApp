//
//  HomeView.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 13.05.2026.
//

import SwiftUI

// MARK: - HomeView

struct HomeView: View {
    
    @StateObject private var viewModel = HomeComposer.compose()
    @EnvironmentObject private var router: NavigationRouter
    
    var body: some View {
        VStack(spacing: 0) {
            if !viewModel.isLoading {
                summaryCard
                filterSegment
            }
            loanList
        }
        .background(ColorProvider.background)
        .navigationTitle("Loan Portfolio")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Logout") {
                    viewModel.logout()
                }
            }
        }
        .onFirstAppear {
            viewModel.loadLoans()
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") { viewModel.dismissError() }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}

// MARK: - Subviews

private extension HomeView {
    var summaryCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(viewModel.formattedTotalAmount)
                .font(FontProvider.heading)
                .foregroundStyle(ColorProvider.textOnPrimary)

            Text(viewModel.loanCountText)
                .font(FontProvider.body)
                .foregroundStyle(ColorProvider.textOnPrimary.opacity(0.85))

            Text(viewModel.averageRateText)
                .font(FontProvider.body)
                .foregroundStyle(ColorProvider.textOnPrimary.opacity(0.85))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(ColorProvider.primary)
        .cornerRadius(14)
        .padding(.horizontal, 16)
        .padding(.top, 12)
    }
    
    var filterSegment: some View {
        Picker("Filter", selection: $viewModel.selectedFilter) {
            ForEach(LoanFilter.allCases, id: \.self) { filter in
                Text(filter.rawValue).tag(filter)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
    var loanList: some View {
        List {
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .padding(.top, 40)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
            } else {
                ForEach(viewModel.filteredLoans) { loan in
                    LoanCard(loan: loan)
                        .onTapGesture {
                            navigateToDetail(loan)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                }
            }
        }
        .listStyle(.plain)
        .background(ColorProvider.background)
        .refreshable {
            await viewModel.refreshLoans()
        }
    }
    
    // MARK: - Navigation
    
    func navigateToDetail(_ loan: Loan) {
        let route = Route.loanDetail(loan)
        router.onDataReceived(from: route) { [weak viewModel] note in
            guard let viewModel else { return }
            viewModel.handleNoteReceived(for: loan, note: note)
        }
        router.push(route)
    }
}
