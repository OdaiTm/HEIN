//
//  Wishlist.swift
//  HEIN
//
//  Created by Odai Tmrawe on 28/11/2026.
//

import SwiftUI

struct Wishlist: View {
    @EnvironmentObject var di: Di

    @State var search: String = ""
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []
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
    Wishlist()
}
