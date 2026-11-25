//
//  CategoryRepository.swift
//  HEIN
//
//  Created by Odai Tmrawe on 25/11/2026.
//

import Foundation

class CategoryRepository :  CategoryRepositoryProtocol {
    
    private let apiService: APIService
    private let dataController: DataController
    private let cdm = CoreDataManager.shared

    init(apiService: APIService, dataController: DataController) {
        self.apiService = apiService
        self.dataController = dataController
    }
    func getCategories() async throws -> [ProductCategory] {
        do{
            var productCategoryList : [ProductCategory] = []
            let cat = try await apiService.getCategoryList()
            for pc in cat {
                productCategoryList.append(ProductCategory(slug: pc.slug, name: pc.name))
            }
            
            return productCategoryList

        }catch{
            return []
        }

       
    }
    
   
    
    
}
