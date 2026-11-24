//
//  ProductRepository.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

protocol ProductRepositoryProtocol {
    
    func getProduct(id: Int) async throws -> Product
    func getProducts(limit: Int,skip: Int) async throws -> [Product]
    func searchProducts(query: String, limit: Int , skip: Int) async throws -> [Product]
    func getProductsByCategory(slug: String,  limit: Int, skip: Int) async throws -> [Product]
    func createProduct(newProduct: ProductInput)async throws
    func updateProduct(id: Int, with: ProductInput)async throws
    func deleteProduct(id: Int)async throws
}
