//
//  TransactionViewModel.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-04.
//



import Foundation

@MainActor

@Observable
final class TransactionViewModel {
	
	
	let service : TransactionProtocol
	
	
	var transactions : [Transaction] = []
	
	var isLoading : Bool = false
	
	var errorMessage : String?
	
	init(service: any TransactionProtocol) {
		self.service = service
	}
	
	func loadTransactions() async {
			guard !isLoading else { return }
			guard !Task.isCancelled else {return}

			isLoading = true
			errorMessage = nil
		
			defer{
				isLoading = false
			}

			do {
				let result = try await service.fetchTransactions()
				
				guard !Task.isCancelled else {return}
				transactions = result

			} catch {
				errorMessage = error.localizedDescription
			}
	}
}

