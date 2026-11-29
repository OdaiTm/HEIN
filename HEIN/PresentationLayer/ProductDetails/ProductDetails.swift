//
//  ProductDetails.swift
//  HEIN
//
//  Created by Odai Tmrawe on 29/11/2026.
//

import SwiftUI

struct ProductDetails: View {
    let product: Product
    @State private var selectedImage = 0
    var body: some View {
        ScrollView{
        VStack{
            VStack(spacing: 0) {

                TabView(selection: $selectedImage) {
                    ForEach(Array(product.images.enumerated()), id: \.offset) { index, image in
                        AsyncImage(url: URL(string: image)) { phase in
                            if let loadedImage = phase.image {
                                loadedImage
                                    .resizable()
                                    .scaledToFill()
                            } else {
                                ProgressView()
                            }
                        }
                        .frame(width: 339, height: 235)
                        .clipped()
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .frame(width: 339, height: 235)

                HStack(spacing: 8) {
                    ForEach(product.images.indices, id: \.self) { index in
                        Circle()
                            .fill(
                                selectedImage == index
                                ? Color(red: 0.992, green: 0.431, blue: 0.529)
                                : Color.gray.opacity(0.35)
                            )
                            .frame(width: 7, height: 7)
                    }
                }
                .padding(.top, 16)
            }
            Text("Size: \(product.dimensions.height)").bold().font(.system(size: 14)).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.top,16)
            
            Text(product.title).bold().font(.system(size: 20)).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.top,16)
           
            Text("in stock: \(product.stock)").font(.system(size: 14)).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.top,8)

            Text("price: \(product.price)$").bold().font(.system(size: 20)).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.top,16)
            Text("Product Details").bold().font(.system(size: 20)).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.top,16)
            
            Text(product.description).font(.system(size: 14)).lineLimit(5).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.top,8)
            
        }
        
        
        
        
    }}
}

#Preview {
//    ProductDetails()
}
