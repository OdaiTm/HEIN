//
//  APIService.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

final class APIService {
    
    let baseURL : String = "https://dummyjson.com/"
    static let shared = APIService()
    
    init(){}
    /// if you set the limit to zero, you will get all products
    func getProducts(limit: Int , skip: Int) async throws -> [ProductDTO]{
        
        let url = URL(string: "\(baseURL)products?limit=\(limit)&skip=\(skip)")
        
        do{
            guard let url = url
            else{
                throw NetworkError.invalidURL
            }
            let (data,response) = try await URLSession.shared.data(from: url)

            guard response is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            let products : ProductsResponseDTO = try JSONDecoder().decode(ProductsResponseDTO.self, from: data)
            return products.products
            
        }catch{
            throw NetworkError.notFound
        }

        
    }
    
    func getProduct(id: Int) async throws -> ProductDTO {
        let url = URL(string: "\(baseURL)products/\(id)")

        do{
            guard let url = url
            else{
                throw NetworkError.invalidURL
            }
            let (data,response) = try await URLSession.shared.data(from: url)

            guard response is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            let product : ProductDTO = try JSONDecoder().decode(ProductDTO.self, from: data)
            return product
            
        }catch{
            throw NetworkError.notFound
        }
        
        
    }
    
    func searchProducts(quere: String,limit: Int , skip: Int) async throws -> [ProductDTO] {

        let url = URL(
            string: "\(baseURL)products/search?q=\(quere)&limit=\(limit)&skip=\(skip)"
        )
        
        do{
            guard let url = url
            else{
                throw NetworkError.invalidURL
            }
            let (data,response) = try await URLSession.shared.data(from: url)

            guard response is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            let products : ProductsResponseDTO = try JSONDecoder().decode(ProductsResponseDTO.self, from: data)
            return products.products
            
            
        }catch{
            throw NetworkError.notFound
        }
        
    }
    
    func getCategoryList() async throws -> [ProductCategoryDTO] {
        let url = URL(
            string: "\(baseURL)products/categories"
        )
        
        do{
            guard let url = url
            else{
                throw NetworkError.invalidURL
            }
            let (data,response) = try await URLSession.shared.data(from: url)

            guard response is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            let ProductCategories : [ProductCategoryDTO] = try JSONDecoder().decode([ProductCategoryDTO].self, from: data)
            return ProductCategories
            
        }catch{
            throw NetworkError.notFound
        }
        
        
        
    }
    
    func getProductsByCategory(category: String)async throws-> [ProductDTO] {
        
        let url = URL(
            string: "\(baseURL)products/category/\(category)"
        )

        do{
            guard let url = url
            else{
                throw NetworkError.invalidURL
            }
            let (data,response) = try await URLSession.shared.data(from: url)

            guard response is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            let products : ProductsResponseDTO = try JSONDecoder().decode(ProductsResponseDTO.self, from: data)
            return products.products
            
            
        }catch{
            throw NetworkError.notFound
        }
        
    }
    
    
    func createNewProduct(newProduct: CreateProductRequestDTO) async throws  -> Int {
        guard let url = URL(string: "\(baseURL)products/add") else { throw NetworkError.unknown
        }
        
        do{
            let productData = try JSONEncoder().encode(newProduct)
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.allHTTPHeaderFields = [
                "Content-Type" : "application/json"
            ]
            request.httpBody = productData
            let (data,res) = try await URLSession.shared.data(for: request)
            
            guard res is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            let product = try JSONDecoder().decode(
                        CreateProductResponseDTO.self,
                        from: data
                    )
            
            return product.id
        }catch{
            return -1
        }
        
    }
    
    func updateProduct(id: Int , product : UpdateProductRequestDTO ) async throws  -> Bool {
        guard let url = URL(string: "\(baseURL)products/\(id)") else { throw NetworkError.unknown
        }
        
        do{
            let productData = try JSONEncoder().encode(product)
            var request = URLRequest(url: url)
            request.httpMethod = "PUT"
            request.allHTTPHeaderFields = [
                "Content-Type" : "application/json"
            ]
            request.httpBody = productData
            let (data,res) = try await URLSession.shared.data(for: request)
            guard res is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            return true
        }catch{
            return false
        }
    }
    
    func deleteProduct(id: Int) async throws  -> Bool {
        
        guard let url = URL(string: "\(baseURL)products/\(id)") else { throw NetworkError.unknown
        }
        do{
            var request = URLRequest(url: url)
            request.httpMethod = "DELETE"
            let (data,res) = try await URLSession.shared.data(for: request)
            guard res is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            return true
        }catch{
            return false
        }
    }
    
    
    
    
    
    
    
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case noInternetConnection
    case requestFailed(Error)
    case decodingFailed(Error)
    case serverError(statusCode: Int)
    case unauthorized
    case notFound
    case badRequest
    case unknown
}
