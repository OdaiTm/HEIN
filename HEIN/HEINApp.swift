import SwiftUI

@main
struct HEINApp: App {

    @State private var path = NavigationPath()
    @StateObject private var di = Di()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $path) {

                ContentView(path: $path)

                    .navigationDestination(for: String.self) { screen in

                        switch screen {

                        case "FprgotPassword":
                            FprgotPassword().navigationBarBackButtonHidden(true)

                        case "SignIn":
                            SignIn(path: $path).navigationBarBackButtonHidden(true)

                        case "SignUp":
                            SignUp(path: $path).navigationBarBackButtonHidden(true)

                        case "Home":
                            Home(path: $path).navigationBarBackButtonHidden(true)

                        default:
                            SignIn(path: $path).navigationBarBackButtonHidden(true)
                        }
                    }
            }
            .environmentObject(di)
        }
    }
}
