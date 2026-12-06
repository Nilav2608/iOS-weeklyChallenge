//
//  ProductService.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-05.
//


import Foundation

protocol ProductService: Sendable {
	func search(query: String) async throws -> [Product]
}

struct RemoteProductService: ProductService {

	func search(query: String) async throws -> [Product] {
		var components = URLComponents(
			string: "https://dummyjson.com/products/search"
		)!

		components.queryItems = [
			URLQueryItem(name: "q", value: query)
		]

		guard let url = components.url else {
			throw URLError(.badURL)
		}

		let (data, response) = try await URLSession.shared.data(
			from: url
		)

		guard let httpResponse = response as? HTTPURLResponse,
			  (200..<300).contains(httpResponse.statusCode)
		else {
			throw URLError(.badServerResponse)
		}

		return try JSONDecoder()
			.decode(ProductSearchResponse.self, from: data)
			.products
	}
}
