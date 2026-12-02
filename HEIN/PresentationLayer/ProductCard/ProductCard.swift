//
//  ProductWithSmallCard.swift
//  HEIN
//
//  Created by Odai Tmrawe on 01/12/2026.
//
//

import SwiftUI

struct ProductCard: View {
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
                Text(product.title).font(.system(size: 20, weight: Font.Weight.black)).frame(width: 151) .fixedSize(horizontal: false, vertical: true) .multilineTextAlignment(.leading)
                Text(product.description).font(.system(size: 10)).fontWeight(.light).frame(width: 148 ,height:  32).padding(.leading,8)
                Text("\(((product.price - (product.price * (product.discountPercentage)/100))).formatted(.number.precision(.fractionLength(2))))$").font(.system(size: 15, weight: Font.Weight.black)).frame(width: 66, height: 15,alignment: .leading).padding(.leading,8)
               
                
                
                
                HStack{Text("\(String((product.price).formatted(.number.precision(.fractionLength(2)))))$").strikethrough().font(.system(size: 12))
                    
                    Text("\(String(product.discountPercentage))% off").bold().font(.system(size: 14)).foregroundStyle(Color(red: 0.980, green: 0.443, blue: 0.537)).bold().font(.system(size: 10))
                
                }.font(.system(size: 20)).padding(.horizontal,16).frame(maxWidth: .infinity,alignment: .leading).padding(.bottom,5)
                
            }
            
        }.foregroundStyle(.primary)
        
    }
}

#Preview {
//    productCard()
}
