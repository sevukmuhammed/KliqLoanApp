//
//  LoanDetailView.swift
//  KliqLoanApp
//
//  Created by Muhammed Sevük on 14.05.2026.
//

import SwiftUI

struct LoanDetailView: View {
    @ObservedObject var viewModel: LoanDetailViewModel
    @EnvironmentObject private var router: NavigationRouter
    @FocusState private var isNoteFocused: Bool
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                detailCard
                noteSection
                saveButton
            }
            .padding(16)
        }
        .background(ColorProvider.background)
        .navigationTitle(viewModel.loanName)
        .navigationBarTitleDisplayMode(.inline)
        .onTapGesture { isNoteFocused = false }
        .onDisappear {
            router.cancelResult(for: viewModel.route)
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") { viewModel.dismissError() }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}

// MARK: - Subviews
private extension LoanDetailView {
    var detailCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            badgeRow
            detailRow(title: "Principal", value: viewModel.formattedAmount)
            detailRow(title: "Interest Rate", value: viewModel.formattedRate)
            detailRow(title: "Due", value: viewModel.dueText)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(ColorProvider.cardBackground)
        .cornerRadius(12)
        .shadow(color: ColorProvider.cardShadow, radius: 6, x: 0, y: 2)
    }
    
    var badgeRow: some View {
        HStack {
            BadgeView(text: viewModel.loanType.uppercased(), color: typeColor)
            BadgeView(text: viewModel.loanStatus.uppercased(), color: statusColor)
            Spacer()
        }
    }
    
    var typeColor: Color {
        switch viewModel.loanTypeRaw {
        case .personal: return ColorProvider.typePersonal
        case .mortgage: return ColorProvider.typeMortgage
        case .auto: return ColorProvider.typeAuto
        case .business: return ColorProvider.typeBusiness
        }
    }

    var statusColor: Color {
        switch viewModel.loanStatusRaw {
        case .active: return ColorProvider.statusActive
        case .overdue: return ColorProvider.statusOverdue
        case .default: return ColorProvider.statusDefault
        case .paid: return ColorProvider.statusPaid
        }
    }
    
    func detailRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(FontProvider.body)
                .foregroundStyle(ColorProvider.textSecondary)
            Spacer()
            Text(value)
                .font(FontProvider.cardTitle)
                .foregroundStyle(ColorProvider.textPrimary)
        }
    }
    
    var noteSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Note")
                .font(FontProvider.cardTitle)
                .foregroundStyle(ColorProvider.textPrimary)

            FormField(
                config: FormFieldConfig(
                    placeholder: "Add a note...",
                    submitLabel: .done,
                    autocapitalization: .sentences,
                    axis: .vertical,
                    lineLimit: 3...6
                ),
                text: $viewModel.note,
                validation: viewModel.noteValidation,
                isFocused: isNoteFocused,
                onSubmit: {
                    isNoteFocused = false
                    viewModel.validateNote()
                }
            )
            .focused($isNoteFocused)
        }
    }
    
    var saveButton: some View {
        AppButton(
            config: ButtonConfig(title: "Save Note"),
            action: {
                isNoteFocused = false
                viewModel.validateNote()
                guard viewModel.isNoteValid else { return }
                router.complete(with: viewModel.note, for: viewModel.route)
                router.pop()
            }
        )
    }

}
