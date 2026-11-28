//
//  productCard.swift
//  HEIN
//
//  Created by Odai Tmrawe on 25/11/2026.
//

import SwiftUI

struct ProductCard: View {
    let product : Product
    var body: some View {
        
        
        
        VStack{
            AsyncImage(url: URL(string: product.thumbnail)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 163, height: 124)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .padding(.bottom, 10)
            Text(product.title).font(.system(size: 20, weight: Font.Weight.black)).frame(width: 151, height: 20)
            Text(product.description).font(.system(size: 10)).fontWeight(.light).frame(width: 148 ,height:  32)
            Text("\(product.price)").font(.system(size: 20, weight: Font.Weight.black)).frame(width: 66, height: 15)
            
            
        }
        
        
    }
}

#Preview {
//    productCard()
}
