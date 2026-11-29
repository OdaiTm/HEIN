//
//  HomeTab.swift
//  HEIN
//
//  Created by Odai Tmrawe on 28/11/2026.
//

import SwiftUI

struct HomeTab: View {
    
    @EnvironmentObject var di: Di

    @State var search: String = ""
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []
    var body: some View {
        ScrollView(showsIndicators: false) {

            VStack(spacing: 16) {
                ScrollView(.horizontal, showsIndicators: false) {

                    HStack() {

                        ForEach(cats, id: \.name) { cat in
                            NavigationLink{
                                CategoryView(slug: cat.slug, limit: 1000, skip: 0).navigationTitle(cat.name)
                            }
                            label:{

                                VStack() {

                                    Image("Rectangle")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 60, height: 60)
                                        .clipShape(Circle())
                                        .overlay {
                                            Circle()
                                                .stroke(
                                                    Color(uiColor: .separator).opacity(0.5),
                                                    lineWidth: 1
                                                )
                                        }
                                    Text(cat.name)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(.primary)
                                        .lineLimit(1)
                                }
                                .frame(width: 65, height: 80).animation(.bouncy)
}
                                
                            
                        }
                    }
                    
                }.contentMargins(.horizontal,16)
                .frame(height: 100)
                .task {
                    do {
                        cats = try await di.categoryUseCase.getCategories()
                    } catch {
                        print("Failed to load categories: \(error)")
                    }
                }
                VStack {

                    Image("Rectangle")
                        .resizable()
                        .scaledToFill()
                        .frame(height: 190)
                        .clipped()
                        .overlay {

                            VStack(alignment: .leading, spacing: 6) {

                                Spacer()

                                Text("50-40% OFF")
                                    .foregroundStyle(.white)
                                    .font(.title)
                                    .bold()

                                Text("Now in (product)")
                                    .foregroundStyle(.white)
                                    .font(.title3)

                                Text("All colours")
                                    .foregroundStyle(.white)
                                    .font(.title3)

                                Button {
                                } label: {
                                    HStack(spacing: 6) {
                                        Text("Shop Now")
                                        Image(systemName: "arrow.forward")
                                    }
                                    .foregroundStyle(.white)
                                    .font(.system(size: 12, weight: .semibold))
                                    .padding(.horizontal, 10)
                                    .frame(height: 32)
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 6)
                                            .stroke(.white, lineWidth: 1)
                                    }
                                }

                                Spacer()
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 12)).padding(.horizontal, 16)
                    HStack(spacing: 7) {

                        Circle()
                            .fill(Color(red: 0.871, green: 0.859, blue: 0.859))

                        Capsule()
                            .fill(Color(red: 1.0, green: 0.639, blue: 0.702))
                            .frame(width: 20)

                        Circle()
                            .fill(Color(red: 0.871, green: 0.859, blue: 0.859))
                    }
                    .frame(width: 55, height: 8)
                    .frame(maxWidth: .infinity)
                }
                HStack {
                    VStack(alignment: .leading, spacing: 6) {

                        Text("Deal of the Day")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(.white)

                        HStack(spacing: 5) {
                            Image(systemName: "clock")
                            Text("Limited time offers")
                                .font(.system(size: 12, weight: .medium))
                        }
                        .foregroundStyle(.white.opacity(0.9))
                    }

                    Spacer()

                    Button {
                    } label: {
                        HStack(spacing: 6) {
                            Text("View all")
                            Image(systemName: "arrow.right")
                        }
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .frame(height: 32)
                        .overlay {
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(.white, lineWidth: 1)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .frame(width: 343, height: 65)
                .background(Color(red: 0.263, green: 0.573, blue: 0.976))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(products, id: \.id) { prod in

                            ProductCard(product: prod)
                                .frame(width: 170, height: 241)
                                .background(Color(uiColor: .secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .shadow(
                                    color: .primary.opacity(0.06),
                                    radius: 6,
                                    y: 3
                                )
                        }
                    }
                    .padding(.horizontal, 16)
                }
                .frame(height: 260)
                .task {
                    do {
                        products = try await di.productUseCase.getProducts(
                            limit: 10,
                            skip: 0
                        )
                    } catch {
                        print("Failed to load products: \(error)")
                    }
                }

            }
//            .padding(.horizontal, 16)
            .padding(.top, 16)
            
            HStack{
                Image("offer").resizable().frame(width: 75,height: 60)
                VStack(alignment: .leading){
                    Text("Special Offers").bold()
                    
                    Text("We make sure you get the\noffer you need at best prices")
                }
                
            }.frame(width: 343,height: 84).padding(.horizontal,16).padding(.top,16)
            
            Image("heels").frame(width: 343,height: 172).padding(.top,16).padding(.horizontal,16).overlay(alignment: .trailing) {
                
                VStack(alignment: .leading, spacing: 8) {

                    Text("Flat and Heels")
                        .font(.system(size: 18, weight: .bold)).foregroundStyle(.black)

                    Text("Stand a chance to get rewarded").foregroundStyle(.black)
                        .font(.system(size: 12))

                    Button {
                    } label: {
                        HStack(spacing: 6) {
                            Text("Shop Now")
                            Image(systemName: "arrow.forward")
                        }
                        .foregroundStyle(.white)
                        .font(.system(size: 12, weight: .semibold))
                        .padding(.horizontal, 10)
                        .frame(height: 32)
                        .background(.red)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
                .foregroundStyle(.primary)
                .frame(width: 163, height: 172, alignment: .leading)
                .padding(.trailing, 16)
            }
            
            HStack {
                VStack(alignment: .leading, spacing: 6) {

                    Text("Trending Products")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)

                    HStack(spacing: 5) {
                        Image(systemName: "calendar")
                        Text("Last Date 29/02/22")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .foregroundStyle(.white.opacity(0.9))
                }

                Spacer()

                Button {
                } label: {
                    HStack(spacing: 6) {
                        Text("View all")
                        Image(systemName: "arrow.right")
                    }
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .frame(height: 32)
                    .overlay {
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(.white, lineWidth: 1)
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(width: 343, height: 65)
            .background(Color(red: 0.992, green: 0.431, blue: 0.529))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(products1, id: \.id) { prod in

                        ProductCard(product: prod)
                            .frame(width: 170, height: 241)
                            .background(Color(uiColor: .secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .shadow(
                                color: .primary.opacity(0.06),
                                radius: 6,
                                y: 3
                            )
                    }
                }
                .padding(.horizontal, 16)
            }
            .frame(height: 260)
            .task {
                do {
                    products1 = try await di.productUseCase.getProducts(
                        limit: 10,
                        skip: 10
                    )
                } catch {
                    print("Failed to load products: \(error)")
                }
            }

            
            VStack{
                
                Image("HotSummer").resizable().frame(width: 343,height: 200)
                
                HStack{
                    VStack(alignment: .leading){
                        Text("New Arrivals").bold()
                        Text("Summer`s Collections")
                    }
                    
                    Button {
                        
                    } label: {
                        HStack(spacing: 6) {
                            Text("View all")
                            Image(systemName: "arrow.right")
                        }
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .frame(width: 89 , height:28).background(.red).clipShape( RoundedRectangle(cornerRadius: 6))
                        .overlay {
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(.white, lineWidth: 1)
                        }
                    }
                }
                
            }.frame(width: 343 ,height: 270).clipShape(RoundedRectangle(cornerRadius: 6)).padding(.top,16).padding(.horizontal,16)

            
            
                      
            Wishlist(search: $search).padding(.top,16)
        
        }.background(Color(uiColor: .systemBackground))
    }
}

#Preview {
    HomeTab()
}
