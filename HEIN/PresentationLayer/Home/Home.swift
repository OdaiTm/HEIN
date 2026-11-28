////
////  Home.swift
////  HEIN
////
////  Created by Odai Tmrawe on 28/11/2026.
////
//
import SwiftUI

struct Home: View {

    @Environment(Di.self) var di

    @State var search: String = ""
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []

    var body: some View {

        VStack(spacing: 0) {
            HStack {

                Button {
                } label: {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20))
                        .foregroundStyle(Color(red: 0.20, green: 0.20, blue: 0.20))
                }

                Spacer()

                Image("logoipsum")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 111.78, height: 31.03)

                Spacer()

                AsyncImage(url: URL(string: di.user?.image ?? "")) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Circle()
                        .fill(Color(red: 0.871, green: 0.859, blue: 0.859))
                        .overlay {
                            Image(systemName: "person.fill")
                                .foregroundStyle(.gray)
                        }
                }
                .frame(width: 40, height: 40)
                .clipShape(Circle())

            }
            .padding(.horizontal, 16)
            .frame(height: 56)

            Spacer(minLength: 16)
            HStack {

                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.gray)

                TextField("Search any Product..", text: $search)
                    .font(.system(size: 14))

                Image(systemName: "microphone")
                    .foregroundStyle(.gray)

            }
            .padding(.horizontal, 12)
            .frame(width: 343, height: 44)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        Color(red: 0.871, green: 0.859, blue: 0.859).opacity(0.5),
                        lineWidth: 1
                    )
            }
            .shadow(color: .black.opacity(0.03), radius: 5, y: 2)

            Spacer(minLength: 16)
            HStack {

                Text("All Featured")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color(red: 0.20, green: 0.20, blue: 0.20))

                Spacer()

                HStack(spacing: 12) {

                    Button {
                    } label: {
                        HStack(spacing: 5) {
                            Text("Sort")
                            Image(systemName: "arrow.up.arrow.down")
                        }
                        .font(.system(size: 12))
                        .foregroundStyle(.black)
                        .padding(8)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }

                    Button {
                    } label: {
                        HStack(spacing: 5) {
                            Text("Filter")
                            Image(systemName: "slider.horizontal.3")
                        }
                        .font(.system(size: 12))
                        .foregroundStyle(.black)
                        .padding(8)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 40)
            ScrollView(showsIndicators: false) {

                VStack(spacing: 16) {
                    ScrollView(.horizontal, showsIndicators: false) {

                        HStack(spacing: 12) {

                            ForEach(cats, id: \.name) { cat in

                                VStack(spacing: 4) {

                                    Image("Rectangle")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 60, height: 60)
                                        .clipShape(Circle())
                                        .overlay {
                                            Circle()
                                                .stroke(
                                                    Color(red: 0.871, green: 0.859, blue: 0.859).opacity(0.5),
                                                    lineWidth: 1
                                                )
                                        }

                                    Text(cat.name)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(Color(red: 0.20, green: 0.20, blue: 0.20))
                                        .lineLimit(1)
                                }
                                .frame(width: 65, height: 80)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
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
                            .clipShape(RoundedRectangle(cornerRadius: 12))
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
                                    .background(.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .shadow(
                                        color: .black.opacity(0.06),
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
                .padding(.horizontal, 16)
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
                            .font(.system(size: 18, weight: .bold))

                        Text("Stand a chance to get rewarded")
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
                    .foregroundStyle(.black)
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
                                .background(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .shadow(
                                    color: .black.opacity(0.06),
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

            
                

                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
            }
        }
        .background(Color(red: 0.992, green: 0.992, blue: 0.992))
    }
}
#Preview {
//    var path: NavigationPath?
    Home()
}
