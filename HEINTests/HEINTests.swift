//
//  HEINTests.swift
//  HEINTests
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Testing
@testable import HEIN

import Foundation
import Testing
@testable import HEIN

struct HEINTests {

 

    @Test(arguments: [1])
    func getProductTest(id: Int) async throws {
        let di = await Di()

        let product = try await di.productUseCase.getProduct(id: id)

        #expect(product.id == id)
        #expect(!product.title.isEmpty)
        
    }

  

    @Test
    func getProductsTest() async throws {
        let di = await Di()

        let limit = 10
        let skip = 0

        let products = try await di.productUseCase.getProducts(
            limit: limit,
            skip: skip
        )

        #expect(!products.isEmpty)
        #expect(products.count <= limit)

        for product in products {
            #expect(!product.title.isEmpty)
            #expect(product.id > 0)
        }
    }

    // MARK: - Search Products

    @Test
    func searchProductsTest() async throws {
        let di = await Di()

        let query = "phone"

        let products = try await di.productUseCase.searchProducts(
            query: query,
            limit: 10,
            skip: 0
        )

        #expect(!products.isEmpty)

        for product in products {
            #expect(
                product.title.localizedCaseInsensitiveContains(query) ||
                product.description.localizedCaseInsensitiveContains(query)
            )
        }
    }

    // MARK: - Get Products By Category

    @Test
    func getProductsByCategoryTest() async throws {
        let di = await Di()

        let category = "beauty"

        let products = try await di.productUseCase.getProductsByCategory(
            slug: category,
            limit: 10,
            skip: 0
        )

        #expect(!products.isEmpty)

        for product in products {
            #expect(product.category.name == category)
        }
    }
}
