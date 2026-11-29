//
//  SplashScreen.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI

struct SplashScreen: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var di: Di

    @State private var navigateToHome = false
    @State private var navigateToSplashInfo = false

    var body: some View {
        
        VStack(alignment: .center){
            Spacer()
            Image("logoipsum")
            Spacer()
        }
        
        
        .onAppear(){
           
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                   navigateToHome = true
               }
        }
        .task {
            do{
                let user = try await di.userUseCase.getCurrentLogedInUser()
                di.user = user
                navigateToHome.toggle()
            }catch{
                navigateToSplashInfo.toggle()

            }

        }
        
        
        .navigationDestination(isPresented: $navigateToHome) {
            Home().navigationBarBackButtonHidden(true)
        }
        .navigationDestination(isPresented: $navigateToSplashInfo) {
            SplashInfo(path: $path).navigationBarBackButtonHidden(true)
        }
    }
    
    
}

#Preview {

}

