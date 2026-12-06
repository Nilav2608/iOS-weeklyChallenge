//
//  ProductSearchView.swift
//  WeeklyChallenge
//
//  Created by Nilavarasu Kumar on 2026-12-05.
//


import SwiftUI

struct ProductSearchView: View {

	@Bindable var viewModel: ProductSearchViewModel

	var body: some View {
		NavigationStack {
			List(viewModel.products) { product in
				VStack(alignment: .leading, spacing: 8) {
					Text(product.title)
						.font(.headline)

					Text(
						product.price,
						format: .currency(code: "CAD")
					)
					.foregroundStyle(.secondary)
				}
			}
			.navigationTitle("Explore")
			.searchable(
				text: $viewModel.query,
				prompt: "Search products"
			)
			.overlay {
				if viewModel.isLoading {
					ProgressView()
				}
			}
		}
	}
}


#Preview {
	ProductSearchView(viewModel: ProductSearchViewModel(service: RemoteProductService()))
}
