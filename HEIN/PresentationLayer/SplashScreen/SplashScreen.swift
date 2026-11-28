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
        
        
        
        
        .navigationDestination(isPresented: $navigateToHome) {
            SplashInfo(path: $path)
        }
    }
    
    
}

#Preview {

}

