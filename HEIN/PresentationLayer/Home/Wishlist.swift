//
//  Wishlist.swift
//  HEIN
//
//  Created by Odai Tmrawe on 28/11/2026.
//

import SwiftUI

struct Wishlist: View {
    @EnvironmentObject var di: Di

    @Binding var search: String
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []
    
     var productsSearch: [Product] {
        if search == ""{
            return products
        }else {
            return products.filter{
                p in
                p.title.localizedCaseInsensitiveContains(search) ||   p.category.name.localizedCaseInsensitiveContains(search)  ||   p.brand.localizedCaseInsensitiveContains(search)
            }
            
        }
        
    }
    
     var productsSearch1: [Product] {
        if search == ""{
            return products1
        }else {
            return products1.filter{
                p in
                p.title.localizedCaseInsensitiveContains(search) ||   p.category.name.localizedCaseInsensitiveContains(search)  ||   p.brand.localizedCaseInsensitiveContains(search)
            }
            
        }
        
    }

    
    
    var body: some View {
        ScrollView{
            HStack(alignment: .top,spacing: 12){
                
                
                LazyVStack(spacing: 12){
                    ForEach(productsSearch,id: \.id){
                        prod in
                        ProductCard(product: prod)
                    }
                }
                
                
                LazyVStack(spacing: 12){
                    ForEach(productsSearch1,id: \.id){
                        prod in
                        ProductCard(product: prod)
                    }
                }
                
            }
            
        }.task {
            do {
                products = try await di.productUseCase.getProducts(
                    limit: 100,
                    skip: 0
                )
                
                
                products1 = try await di.productUseCase.getProducts(
                    limit: 100,
                    skip: 100
                )
                
                
            } catch {
                print("Failed to load products: \(error)")
            }
        }




    }
}

#Preview {
//    Wishlist()
}
