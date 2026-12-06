//
//  ProductServiceViewModel.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-05.
//


import Foundation
import Observation

@MainActor
@Observable
final class ProductSearchViewModel {

	var query = "" {
		didSet{
			scheduleSearch()
		}
	}

	private(set) var products: [Product] = []
	private(set) var isLoading = false
	private(set) var errorMessage: String?

	private let service: any ProductService

	init(service: any ProductService) {
		self.service = service
	}
	
	@ObservationIgnored
	private var searchTask : Task<Void, Never>?
	
	
	private func scheduleSearch(){
		searchTask?.cancel()
		checkEmptyQueryAndReturnEmpty()
		searchTask = Task{
			try? await Task.sleep(for: .milliseconds(300))
			guard !Task.isCancelled, !query.isEmpty else{return}
			await search()
		}
	}
	
	private func checkEmptyQueryAndReturnEmpty(){
		guard !query.isEmpty else{
			products = []
			return
		}
	}
	

	private func search() async {
		checkEmptyQueryAndReturnEmpty()
		isLoading = true
		errorMessage = nil

		defer {
			isLoading = false
		}

		do {
			let data = try await service.search(
				query: query
			)
			
			checkEmptyQueryAndReturnEmpty()
			products = data
			
		} catch {
			errorMessage = error.localizedDescription
		}
	}
}

