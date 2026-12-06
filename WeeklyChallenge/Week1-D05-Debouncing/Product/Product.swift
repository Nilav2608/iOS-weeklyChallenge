//
//  Product.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-05.
//

import Foundation

struct Product: Identifiable, Codable, Sendable {
	let id: Int
	let title: String
	let price: Double
}

struct ProductSearchResponse: Codable, Sendable {
	let products: [Product]
}
