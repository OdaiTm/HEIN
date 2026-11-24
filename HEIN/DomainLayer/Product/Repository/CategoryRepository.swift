//
//  CategoryRepository.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

protocol CategoryRepository {
    
    func getCategories() async throws ->[ProductCategory]
    func getCategory(slug: String) async throws ->ProductCategory
}
