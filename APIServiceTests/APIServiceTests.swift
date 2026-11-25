//
//  APIServiceTests.swift
//  APIServiceTests
//
//  Created by Odai Tmrawe on 25/11/2026.
//

import Testing

import Foundation
import Testing
@testable import HEIN

struct APIServiceTests {

    let api = APIService.shared

    // MARK: - Get Product

    @Test(arguments: [1])
    func getProductTest(id: Int) async throws {
        let product = try await api.getProduct(id: id)

        #expect(product.id == id)
        #expect(!product.title.isEmpty)
        #expect(product.price >= 0)
    }

    // MARK: - Get Products

    @Test
    func getProductsTest() async throws {
        let response = try await api.getProducts(limit: 10, skip: 10)

        #expect(!response.isEmpty)
        #expect(response.count <= 10)
        

        for product in response {
            #expect(product.id > 0)
            #expect(!product.title.isEmpty)
        }
    }

    // MARK: - Search Products

    @Test
    func searchProductsTest() async throws {
        let query = "phone"

        let response = try await api.searchProducts(
            quere: query,
            limit: 10,
            skip: 10
        )

        #expect(!response.isEmpty)

        for product in response {
            #expect(
                product.title.localizedCaseInsensitiveContains(query) ||
                product.description.localizedCaseInsensitiveContains(query)
            )
        }
    }

    // MARK: - Get Categories

    @Test
    func getCategoryListTest() async throws {
        let categories = try await api.getCategoryList()

        #expect(!categories.isEmpty)
    }

    // MARK: - Get Products By Category

    @Test
    func getProductsByCategoryTest() async throws {
        let category = "smartphones"

        let response = try await api.getProductsByCategory(category: category)

        #expect(!response.isEmpty)

        for product in response {
            #expect(product.category == category)
        }
    }

    // MARK: - Create Product

    @Test
    func createProductTest() async throws {
        let product = CreateProductRequestDTO(
        
            title: "iPhone 15 Pro",
            description: "Apple iPhone 15 Pro with 256GB storage and advanced camera system.",
            price: 999.99,
            discountPercentage: 10.5,
            rating: 4.8,
            stock: 25,
            brand: "Apple",
            tags: ["smartphone", "apple", "ios"],
            category: "smartphones",
            images: [
                "https://example.com/iphone-front.jpg",
                "https://example.com/iphone-back.jpg"
            ],
            thumbnail: "https://example.com/iphone-thumbnail.jpg",
            reviews: [
                ReviewDTO(
                    rating: 5,
                    comment: "Excellent phone!",
                    date: "2026-11-20T10:00:00.000Z",
                    reviewerName: "John",
                    reviewerEmail: "john@example.com"
                )
            ],
            dimensions: DimensionsDTO(
                width: 7.1,
                height: 14.6,
                depth: 0.8
            ),
            availability: "In Stock",
            sku: "APL-IP15P-256",
            weight: 187,
            warrantyInformation: "1 year manufacturer warranty",
            shippingInformation: "Ships within 2 business days",
            returnPolicy: "30 days return policy",
            minimumOrderQuantity: 1,
            meta: ProductMetaDTO(
                createdAt: "2026-01-01T10:00:00.000Z",
                updatedAt: "2026-11-20T10:00:00.000Z",
                barcode: "1234567890123",
                qrCode: "https://example.com/qr-code.png"
            )
        )

        let productID = try await api.createNewProduct(
            newProduct: product
        )

        #expect(productID > 0)
    }

    // MARK: - Update Product

    @Test
    func updateProductTest() async throws {
        let updatedProduct = UpdateProductRequestDTO(
            title: "iPhone 15 Pro",
            description: "Apple iPhone 15 Pro with 256GB storage and advanced camera system.",
            price: 999.99,
            discountPercentage: 10.5,
            rating: 4.8,
            stock: 25,
            brand: "Apple",
            tags: ["smartphone", "apple", "ios"],
            category: "smartphones",
            images: [
                "https://example.com/iphone-front.jpg",
                "https://example.com/iphone-back.jpg"
            ],
            thumbnail: "https://example.com/iphone-thumbnail.jpg",
            reviews: [
                ReviewDTO(
                    rating: 5,
                    comment: "Excellent phone!",
                    date: "2026-11-20T10:00:00.000Z",
                    reviewerName: "John",
                    reviewerEmail: "john@example.com"
                )
            ],
            dimensions: DimensionsDTO(
                width: 7.1,
                height: 14.6,
                depth: 0.8
            ),
            availability: "In Stock",
            sku: "APL-IP15P-256",
            weight: 187,
            warrantyInformation: "1 year manufacturer warranty",
            shippingInformation: "Ships within 2 business days",
            returnPolicy: "30 days return policy",
            minimumOrderQuantity: 1,
            meta: ProductMetaDTO(
                createdAt: "2026-01-01T10:00:00.000Z",
                updatedAt: "2026-11-20T10:00:00.000Z",
                barcode: "1234567890123",
                qrCode: "https://example.com/qr-code.png"
            )
        )

        let result = try await api.updateProduct(
            id: 1,
            product: updatedProduct
        )

        #expect(result)
    }

    // MARK: - Delete Product

    @Test
    func deleteProductTest() async throws {
        let result = try await api.deleteProduct(id: 1)

        #expect(result)
    }
}
