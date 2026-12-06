//
//  TransactionView.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-04.
//

import Foundation
import SwiftUI


struct TransactionView : View {
	
	@State private var viewModel : TransactionViewModel
	
	var body: some View {
		List(viewModel.transactions) { transaction in
			HStack{
				Text(transaction.merchant)
				Spacer()
				Text(transaction.amount, format: .currency(code: "CAD"))
			}
		}
		.overlay(content: {
			if viewModel.isLoading{
				ProgressView()
			}
		})
		.task {
			await viewModel.loadTransactions()
		}
		.refreshable {
			await viewModel.loadTransactions()
		}
	}
}
