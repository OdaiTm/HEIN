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
    private let cdm = CoreDataManager.shared
       init(
           apiService: APIService,
           dataController: DataController
       ) {
           self.apiService = apiService
           self.dataController = dataController
       }
    
    
    func getProduct(id: Int) async throws -> Product {
        do{
            let dto = try cdm.read(id: id)
            return dto
        }catch {
            let dto = try await apiService.getProduct(id: id)
            cdm.create(product: dto)
            return ProductMapper.shared.toProduct(dto: dto)
        }
        
        }

    
    func getProducts(limit: Int, skip: Int) async throws -> [Product] {
        

        do{
           let data = try cdm.getProducts(limit: limit, skip: skip)
            if data.count < limit {
                let dto = try await apiService.getProducts(limit: limit - data.count, skip: skip +  data.count )
                return ProductMapper.shared.toProducts(dto: dto)
            }
            return data
        }catch{
            throw NetworkError.unknown
        }
        
    }
    
    func searchProducts(query: String, limit: Int, skip: Int) async throws -> [Product] {
       
        do{
            let data = try cdm.searchProducts(query: query, limit: limit, skip: skip)
            if data.count < limit {
                let dto = try await apiService.searchProducts(quere: query,limit: limit - data.count, skip: skip +  data.count )
                return ProductMapper.shared.toProducts(dto: dto)
            }
            return data
        }catch{
            throw NetworkError.unknown
        }
        
        
    }
    
    func getProductsByCategory(slug: String, limit: Int, skip: Int) async throws -> [Product] {
        let dto = try await apiService.getProductsByCategory(category: slug)
        return ProductMapper.shared.toProducts(dto: dto)
    }
    
    
    func createProduct(newProduct: CreateProductRequestDTO) async throws {
        do{
         let id =  try await apiService.createNewProduct(newProduct: newProduct)
            let dto = try await apiService.getProduct(id: id)
            cdm.create(product: dto)
            
        }catch {
            throw NetworkError.notFound
        }


    }
    
    func updateProduct(id: Int, with product: UpdateProductRequestDTO) async throws {
        do{
          try await apiService.updateProduct(id: id, product: product )
            cdm.update(id: id, details: product)
        }catch {
            throw NetworkError.notFound
        }
    }
    
    func deleteProduct(id: Int) async throws  {
        do{
          if   try await apiService.deleteProduct(id: id)
            {
                cdm.delete(id: id)
            }
        }catch{
            
        }
    }
    
    
}
