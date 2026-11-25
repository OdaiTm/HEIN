//
//  CategoryUseCase.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct CategoryUseCase {
    
    private var repository: CategoryRepositoryProtocol
    
    init(repository: CategoryRepositoryProtocol) {
        self.repository = repository
    }
    
    func getCategories() async throws ->[ProductCategory] {
        
        do{
            let categories = try await repository.getCategories()
            return categories
        } catch {
            throw error
        }
    }
    

}
