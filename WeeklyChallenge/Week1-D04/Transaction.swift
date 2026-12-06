//
//  Transaction.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-04.
//


import Foundation


struct Transaction: Identifiable, Sendable {
	let id : UUID
	let merchant : String
	let amount : Double
}



protocol TransactionProtocol : Sendable {
	func fetchTransactions() async throws -> [Transaction]
}
