//
//  CategoryView.swift
//  HEIN
//
//  Created by Odai Tmrawe on 29/11/2026.
//

import SwiftUI

struct CategoryView: View {
    @EnvironmentObject var di: Di

    @State var search: String = ""
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []
    var slug: String
    var limit: Int
    var skip: Int
    
    var body: some View {
        ScrollView{
            HStack(alignment: .top,spacing: 12){
                
                LazyVStack(spacing: 12){
                    ForEach(products,id: \.id){
                        prod in
                        ProductCard(product: prod)
                    }
                }
                
                LazyVStack(spacing: 12){
                    ForEach(products1,id: \.id){
                        prod in
                        ProductCard(product: prod)
                    }
                }
                
            }
            
        }.task {
            do {
                products = try await di.productUseCase.getProductsByCategory(slug: slug,
                    limit: limit/2,
                    skip: 0
                )
                
                
                products1 = try await di.productUseCase.getProductsByCategory(slug: slug,
                    limit: limit/2,
                    skip: limit/2
                )
                
                
            } catch {
                print("Failed to load products: \(error)")
            }
        }




    }
}

#Preview {
//    CategoryView()
}
