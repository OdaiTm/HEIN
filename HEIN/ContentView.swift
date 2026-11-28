//
//  ContentView.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import SwiftUI

struct ContentView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack {
            NavigationStack{
                SplashScreen(path: $path)
//                Home()
            }.navigationBarBackButtonHidden(false)
        }
        .padding()
    }
}

#Preview {
//    ContentView()
}
