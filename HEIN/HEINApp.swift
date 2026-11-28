//
//  HEINApp.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//
import SwiftUI

@main
struct HEINApp: App {

    @State private var path = NavigationPath()
    @State var di: Di = Di()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $path) {

                ContentView(path: $path).environmentObject(di)
                    .navigationDestination(for: String.self) { screen in

                        switch screen {

                        case "FprgotPassword":
                            FprgotPassword()

                        case "SignIn":
                            SignIn(path: $path)

                        case "SignUp":
                            SignUp(path: $path)

                        case "Home":
                            Home(/*path: $path*/)

                        default:
                            SignIn(path: $path)
                        }
                    }
            }
           
        }
    }
}
