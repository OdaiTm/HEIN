//
//  productCard.swift
//  HEIN
//
//  Created by Odai Tmrawe on 25/11/2026.
//

import SwiftUI

struct ProductWithSmallCard: View {
    let product : Product
    var body: some View {
        
        NavigationLink{
            
            ProductDetails(product: product).navigationTitle(product.title)
            
        }label:{
            VStack(alignment: .leading){
                AsyncImage(url: URL(string: product.thumbnail)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 163, height: 124)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.bottom, 10)
                Text(product.title).font(.system(size: 20, weight: Font.Weight.black)).frame(width: 151, height: 20,alignment: .leading).padding(.leading,8)
                Text(product.description).font(.system(size: 10)).fontWeight(.light).frame(width: 148 ,height:  32)
                Text("\(String(product.price))$").font(.system(size: 15, weight: Font.Weight.black)).frame(width: 66, height: 15)
            }
            
        }.foregroundStyle(.primary)
        
    }
}

#Preview {
//    productCard()
}
