//
//  ProductRepository.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

class ProductRepository : ProductRepositoryProtocol {
    
    private let apiService: APIService
    private let dataController: DataController

       init(
           apiService: APIService,
           dataController: DataController
       ) {
           self.apiService = apiService
           self.dataController = dataController
       }
    
    
    func getProduct(id: Int) async throws -> Product {
        let dto = try await apiService.getProduct(id: id)
        return ProductMapper.shared.toProduct(dto: dto)
        }

    
    func getProducts(limit: Int, skip: Int) async throws -> [Product] {
        
        let dto = try await apiService.getProducts(limit: limit, skip: skip)
        return ProductMapper.shared.toProducts(dto: dto)

    }
    
    func searchProducts(query: String, limit: Int, skip: Int) async throws -> [Product] {
        let dto = try await apiService.searchProducts(quere: query, limit: limit, skip: skip)
        return ProductMapper.shared.toProducts(dto: dto)
    }
    
    func getProductsByCategory(slug: String, limit: Int, skip: Int) async throws -> [Product] {
        let dto = try await apiService.getProductsByCategory(category: slug)
        return ProductMapper.shared.toProducts(dto: dto)
    }
    
    func createProduct(newProduct: ProductInput) async throws {
        do{
          try await apiService.createNewProduct(newProduct: ProductMapper.shared.toCreateProductRequestDTO(dto: newProduct))

        }catch {
            throw NetworkError.notFound
        }


    }
    
    func updateProduct(id: Int, with product: ProductInput) async throws {
        do{
          try await apiService.updateProduct(id: id, product:  ProductMapper.shared.toUpdateProductRequestDTO(dto: product))

        }catch {
            throw NetworkError.notFound
        }
    }
    
    func deleteProduct(id: Int) async throws  {
        do{
            try await apiService.deleteProduct(id: id)
        }catch{
            
        }
    }
    
    
}
