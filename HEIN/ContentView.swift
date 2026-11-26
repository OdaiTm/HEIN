//
//  ContentView.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            NavigationStack{
                SplashScreen()
            }.navigationBarBackButtonHidden(false)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
