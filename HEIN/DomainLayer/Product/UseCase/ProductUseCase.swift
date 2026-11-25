//
//  ProductUseCase.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct ProductUseCase {
    
    private var repository: ProductRepositoryProtocol
    
    init(repository: ProductRepositoryProtocol) {
        self.repository = repository
    }
    
    func getProduct(id: Int) async throws ->Product {
        do{
            let product = try await repository.getProduct(id: id)
            return product
        }catch {
            throw error
        }
    }
    
    
    
    func getProducts(limit: Int,skip: Int) async throws -> [Product] {
        
        do{
            let products = try await repository.getProducts(limit: limit, skip: skip)
            return products
        }catch {
            throw error
        }
        
    }
    
    
    
    func searchProducts(query: String, limit: Int , skip: Int) async throws -> [Product] {
        
        do{
            let products = try await repository.searchProducts(query: query, limit: limit, skip: skip)
            return products
        }catch {
            throw error
        }
       
    }
    
    
    
    func getProductsByCategory(slug: String,  limit: Int, skip: Int) async throws -> [Product] {
        
        do{
            let products = try await repository.getProductsByCategory(slug: slug, limit: limit, skip: skip)
            return products
        }catch {
            throw error
        }
    }
    
    func createProduct(newProduct: CreateProductRequestDTO) async throws {
        
        do{
           try await repository.createProduct(newProduct: newProduct)
        }catch{
            
        }
    }
    

    func updateProduct(id: Int, with new: UpdateProductRequestDTO) async throws {
        
        do{
            try await repository.updateProduct(id: id, with: new)
        }catch{
            
        }
    }
    
    func deleteProduct(id: Int) async throws {
        
        do{
         try   await repository.deleteProduct(id: id)
        }catch{
            
        }
    }
    
}
