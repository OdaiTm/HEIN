//
//  Product.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct Product {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let tags: [String]
    let stock: Int
    let brand: String
    let category: ProductCategory
    let images: [String]
    let thumbnail: String
    let reviews: [ProductReview]
    let dimensions: ProductDimensions
    let availability: ProductAvailability
    let sku: String
    let returnPolicy: String
    let shippingInformation: String
    let warrantyInformation: String
}
