////
////  SplashScreen.swift
////  HEIN
////
////  Created by Odai Tmrawe on 26/11/2026.
////
//
//import SwiftUI
//
//struct SplashScreen: View {
//    @Binding var path: NavigationPath
//    @EnvironmentObject var di: Di
//
//    @State private var navigateToHome = false
//    @State private var navigateToSplashInfo = false
//
//    var body: some View {
//        
//        VStack(alignment: .center){
//            Spacer()
//            Image("logoipsum")
//            Spacer()
//        }
//        
//        
//        .onAppear(){
//           
//            
//            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
//                   navigateToHome = true
//               }
//        }
//        .task {
//            do{
//                let user = try await di.userUseCase.getCurrentLogedInUser()
//                di.user = user
//                navigateToHome.toggle()
//            }catch{
//                navigateToSplashInfo.toggle()
//
//            }
//
//        }
//        
//        
//        .navigationDestination(isPresented: $navigateToHome) {
//            Home(path: $path).navigationBarBackButtonHidden(true)
//        }
//        .navigationDestination(isPresented: $navigateToSplashInfo) {
//            SplashInfo(path: $path).navigationBarBackButtonHidden(true)
//        }
//    }
//    
//    
//}
//
//#Preview {
//
//}
//
import SwiftUI

struct SplashScreen: View {

    @Binding var path: NavigationPath

    @EnvironmentObject var di: Di

    @State private var navigateToHome = false
    @State private var navigateToSplashInfo = false

    var body: some View {

        VStack(alignment: .center) {
            Spacer()

            Image("logoipsum")

            Spacer()
        }
        .task {
            do {
                let user = try await di.userUseCase.getCurrentLogedInUser()

                di.user = user

                try await Task.sleep(for: .seconds(5))

                navigateToHome = true

            } catch {
                try? await Task.sleep(for: .seconds(5))

                navigateToSplashInfo = true
            }
        }
        .navigationDestination(isPresented: $navigateToHome) {
            Home(path: $path)
                .navigationBarBackButtonHidden(true)
        }
        .navigationDestination(isPresented: $navigateToSplashInfo) {
            SplashInfo(path: $path)
                .navigationBarBackButtonHidden(true)
        }
    }
}
