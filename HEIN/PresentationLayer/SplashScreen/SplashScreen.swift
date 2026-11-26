//
//  SplashScreen.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI

struct SplashScreen: View {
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
            SplashInfo()
        }
    }
    
    
}

#Preview {
    SplashScreen()
}

