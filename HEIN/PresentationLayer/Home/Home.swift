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
    @State var isSideBarShown: Bool = false
    @State var search: String = ""
    @State var cats: [ProductCategory] = []
    @State var products: [Product] = []
    @State var products1: [Product] = []
    @State var bottomBarState: bottomBarStates = .home
    @Binding var path: NavigationPath
    var body: some View {

        VStack(spacing: 0) {
            HStack {
               
                Button {
                    isSideBarShown.toggle()
                } label: {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20))
                        .foregroundStyle(Color(UIColor(.primary)))
                }

                Spacer()

                Image("logoipsum")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 111.78, height: 31.03)

                Spacer()

                NavigationLink{
                    Profile(path: $path)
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
            if bottomBarState != .settings{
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
                                Text("Sort").foregroundStyle(Color(UIColor(.primary)))
                                Image(systemName: "arrow.up.arrow.down").foregroundStyle(Color(UIColor(.primary)))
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
                                Text("Filter").foregroundStyle(Color(UIColor(.primary)))
                                Image(systemName: "slider.horizontal.3").foregroundStyle(Color(UIColor(.primary)))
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
            }
            
            switch bottomBarState {
            case .home:
                HomeTab().navigationBarBackButtonHidden(true)
            case .wishlist:
                Wishlist(search: $search).navigationBarBackButtonHidden(true)
            case .store:
                Wishlist(search: $search).navigationBarBackButtonHidden(true)
            case .search:
                Wishlist(search: $search).navigationBarBackButtonHidden(true)
            case .settings:
                Profile(path:$path ).navigationBarBackButtonHidden(true)
            }
            
            HStack {
                Button {
                    bottomBarState = .home
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "house")
                        Text("Home")
                    }
                }.frame(width: 53 , height: 56).foregroundStyle(bottomBarState == .home ? .red : .primary )

                Spacer(minLength: 16)

                Button {
                    bottomBarState = .wishlist
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "heart")
                        Text("Wishlist")
                    }
                }.frame(width: 53 , height: 56).foregroundStyle(bottomBarState == .wishlist ? .red : .primary )

            
                Spacer()

                Button {
                    bottomBarState = .search
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "magnifyingglass")
                        Text("Search")
                    }
                }.frame(width: 53 , height: 56).foregroundStyle(bottomBarState == .search ? .red : .primary )

                Spacer(minLength: 16)

                Button {
                    bottomBarState = .settings
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "gearshape")
                        Text("Settings")
                    }
                }.frame(width: 53 , height: 56).foregroundStyle(bottomBarState == .settings ? .red : .primary )
            }
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(.secondary)
            .buttonStyle(.plain)
            .padding(.horizontal, 12)
            .padding(.top, 16).overlay(alignment: .centerFirstTextBaseline){
                
                
                Button {
                    bottomBarState = .store
                } label: {
                 
                    Image(systemName: "cart").frame(width: 53 , height: 56,alignment: .center).background(bottomBarState == .store ? Color(red: 248/255, green: 55/255, blue: 88/255): Color(uiColor: .systemBackground) ).clipShape(Circle()).offset(x: 0, y: -15).shadow(radius: 10)
                    
                }.foregroundStyle(bottomBarState == .store ? .white : .primary)

              
            }
            
        }
        .background(Color(uiColor: .systemBackground))
        .frame(maxWidth: .infinity).sheet(isPresented: $isSideBarShown ){
            VStack(alignment: .leading){
                HStack(alignment: .center){
                    AsyncImage(url: URL(string: di.user.image)).frame(width: 103, height: 98).clipShape(RoundedRectangle(cornerRadius: 100))
                }.frame(maxWidth: .infinity).padding(.top,31)
                
             Spacer()
                
                Button{
                        do{
                            try di.userUseCase.logout()
                            path = NavigationPath()
                             path.append("SignIn")
                        }catch{
                            
                        }
                    
                }
                label: {
                    HStack {
                        Text("Sign out")
                            .foregroundStyle(.white).bold().font(.system(size: 20))
                    }
                    .frame(width: 317, height: 55)
                    .background(Color(red: 248/255, green: 55/255, blue: 88/255)).clipShape(RoundedRectangle(cornerRadius: 10)).overlay{
                        RoundedRectangle(cornerRadius: 10).stroke(Color(red: 248/255, green: 55/255, blue: 88/255))
                    }
                    .frame(maxWidth: .infinity)
                }
                
            }.presentationDetents([.medium])
        }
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
//    Home()
    
}
