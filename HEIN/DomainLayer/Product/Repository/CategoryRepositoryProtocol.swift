//
//  CategoryRepository.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

protocol CategoryRepositoryProtocol {
    
    func getCategories() async throws ->[ProductCategory]
//    func getCategory(slug: String) async throws ->ProductCategory
}
