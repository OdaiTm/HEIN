////
////  Home.swift
////  HEIN
////
////  Created by Odai Tmrawe on 28/11/2026.
////
//
import SwiftUI

struct Home: View {

    @EnvironmentObject var di: Di

    @State var search: String = ""
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []
    @State var bottomBarState: bottomBarStates = .home
    var body: some View {

        VStack(spacing: 0) {
            HStack {

                Button {
                } label: {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20))
                        .foregroundStyle(.primary)
                }

                Spacer()

                Image("logoipsum")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 111.78, height: 31.03)

                Spacer()

                NavigationLink{
                    Profile()
                }
                label:{
                    AsyncImage(url: URL(string: di.user.image)) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        Circle()
                            .fill(Color(red: 0.871, green: 0.859, blue: 0.859))
                            .overlay {
                                Image(systemName: "person.fill")
                                    .foregroundStyle(.secondary)
                            }
                    }
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
                }

            }
            .padding(.horizontal, 16)
            .frame(height: 56)

            Spacer(minLength: 16)
            HStack {

                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)

                TextField("Search any Product..", text: $search)
                    .font(.system(size: 14))

                Image(systemName: "microphone")
                    .foregroundStyle(.secondary)

            }
            .padding(.horizontal, 12)
            .frame(width: 343, height: 44)
            .background(Color(uiColor: .secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        Color(red: 0.871, green: 0.859, blue: 0.859).opacity(0.5),
                        lineWidth: 1
                    )
            }
            .shadow(color: .primary.opacity(0.03), radius: 5, y: 2)

            Spacer(minLength: 16)
            HStack {

                Text("All Featured")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.primary)

                Spacer()

                HStack(spacing: 12) {

                    Button {
                    } label: {
                        HStack(spacing: 5) {
                            Text("Sort").foregroundStyle(.primary)
                            Image(systemName: "arrow.up.arrow.down")
                        }
                        .font(.system(size: 12))
                        .foregroundStyle(.primary)
                        .padding(8)
                        .background(Color(uiColor: .secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }

                    Button {
                    } label: {
                        HStack(spacing: 5) {
                            Text("Filter").foregroundStyle(.primary)
                            Image(systemName: "slider.horizontal.3")
                        }
                        .font(.system(size: 12))
                        .foregroundStyle(.primary)
                        .padding(8)
                        .background(Color(uiColor: .secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 40)
            
            switch bottomBarState {
            case .home:
                HomeTab().navigationBarBackButtonHidden(true)
            case .wishlist:
                Wishlist().navigationBarBackButtonHidden(true)
            case .store:
                HomeTab().navigationBarBackButtonHidden(true)
            case .search:
                HomeTab().navigationBarBackButtonHidden(true)
            case .settings:
                HomeTab().navigationBarBackButtonHidden(true)
            }
            
            HStack {
                Button {
                    bottomBarState = .home
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "house")
                        Text("Home")
                    }
                }.frame(width: 53 , height: 56)

                Spacer()

                Button {
                    bottomBarState = .wishlist
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "heart")
                        Text("Wishlist")
                    }
                }.frame(width: 53 , height: 56)

            
                Spacer()

                Button {
                    bottomBarState = .search
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "magnifyingglass")
                        Text("Search")
                    }
                }.frame(width: 53 , height: 56)

                Spacer()

                Button {
                    bottomBarState = .settings
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "gearshape")
                        Text("Settings")
                    }
                }.frame(width: 53 , height: 56)
            }
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(.secondary)
            .buttonStyle(.plain)
            .padding(.horizontal, 12)
            .padding(.top, 16)
            
        }
        .background(Color(uiColor: .systemBackground))
        .frame(maxWidth: .infinity)
    }
    
    
    
    
    enum bottomBarStates{
        case home
        case wishlist
        case store
        case search
        case settings
    }
    
    
}

#Preview {
//    var path: NavigationPath?
    Home()
    
}
