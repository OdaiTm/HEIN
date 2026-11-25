//
//  CreateProductRequestDTO.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct CreateProductRequestDTO: Codable {
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int

    let brand: String?
    let tags: [String]
    let category: String
    let images: [String]
    let thumbnail: String

    let reviews: [ReviewDTO]
    let dimensions: DimensionsDTO

    let availability: String?
    let sku: String?
    let weight: Int?
    let warrantyInformation: String?
    let shippingInformation: String?
    let returnPolicy: String?

    let minimumOrderQuantity: Int
    let meta: ProductMetaDTO
}

struct CreateProductResponseDTO: Decodable {
    let id: Int
    let title: String
    let price: Double?
}
