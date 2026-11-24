//
//  ProductInput.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct ProductInput {
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double
    let stock: Int
    let images: [String]
    let thumbnail: String
    let dimensions: ProductDimensions
    let availability: ProductAvailability
}
