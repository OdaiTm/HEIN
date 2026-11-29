//
//  SignIn.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI

struct SignIn: View {
    @EnvironmentObject var di: Di 
    @Binding var path: NavigationPath
    @State var username: String = ""
    @State var password: String = ""
    @State var isShown: Bool = false
    @FocusState  var isEmailFocused: Bool
    var body: some View {
     
        ScrollView{
            VStack(alignment: .leading,spacing: 0){
                
                Spacer(minLength: 63)
                Text("Welcome\nBack!")
                    .foregroundStyle(.primary)
                    .font(.system(size: 36))
                    .bold()
                    .lineLimit(2)
                    .frame(width: 185, height: 86)
                    .multilineTextAlignment(.leading).padding(.leading,32)
                
                
                Spacer(minLength: 36)
            HStack{
                Image("User")
                TextField("Username or Email", text: $username).keyboardType(.emailAddress).focused($isEmailFocused)
            }
                
            .padding()
            .frame(width: 317, height: 55)
            .background(Color(uiColor: .secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay{
                
                    RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.659, green: 0.659, blue: 0.663))
                }.frame(maxWidth: .infinity)
                
                
                Spacer(minLength: 31)
                
                VStack(alignment: .trailing){ HStack{
                    Image("Lock")
                    TextField("Password", text: $password).keyboardType(.emailAddress).focused($isEmailFocused)
                    Button{
                        isShown.toggle()
                    }
                    label:{
                        Image("eye")
                    }
                }.padding()
                        .frame(width: 317, height: 55)
                        .background(Color(uiColor: .secondarySystemBackground)).clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay{
                        RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.659, green: 0.659, blue: 0.663))
                    }
                   Button("Forgot Password?"){
                       path = NavigationPath()
                        path.append("FprgotPassword")
                   }.foregroundStyle(.red).font(.system(size: 20))
               }.frame(maxWidth: .infinity)
                Spacer(minLength: 76)
                Button {
                    Task{
                        if !(username.isEmpty && password.isEmpty) {
                          let isLoged =  await try di.userUseCase.login(username: username, password: password)
                            if !isLoged.firstName.isEmpty
                                {
                                di.user = isLoged
                                        path = NavigationPath()
                                         path.append("Home")
                                }
                      }
                        
                    }

                } label: {
                    HStack {
                        Text("Login")
                            .foregroundStyle(.white).bold().font(.system(size: 20))
                    }
                    .frame(width: 317, height: 55)
                    .background(Color(red: 248/255, green: 55/255, blue: 88/255)).clipShape(RoundedRectangle(cornerRadius: 10)).overlay{
                        RoundedRectangle(cornerRadius: 10).stroke(Color(red: 248/255, green: 55/255, blue: 88/255))
                    }
                    .frame(maxWidth: .infinity)
                }
                
                Spacer(minLength: 75)
                
                VStack{
                    HStack{
                        Text("-OR Continue with-").font(.caption).foregroundStyle(.secondary)
                    }.frame(maxWidth: .infinity)
                    Spacer()
                    HStack{
                        continueWith("google")
                        continueWith("apple")
                        continueWith("facebook")
                    }.frame(maxWidth: .infinity)
                    Spacer(minLength: 28)
                    
                    HStack{
                        Text("Create An Account").foregroundStyle(.secondary).font(.system(size:12))
                        NavigationLink{
                            SignUp(path: $path).navigationBarBackButtonHidden(true)
                        }
                        label: {
                            Text("Sign Up").underline(true,color: Color(red: 248/255, green: 55/255, blue: 88/255)).foregroundStyle(Color(red: 248/255, green: 55/255, blue: 88/255)).font(.system(size:12))
                        }
                        
                    }.frame(maxWidth: .infinity)
                    
                }.frame(width: 194 , height: 136).frame(maxWidth: .infinity)
               Spacer()
                
            }.frame(maxWidth: .infinity)
        }.onTapGesture {
            isEmailFocused = false
        }.scrollIndicators(.hidden)

    }
}

//#Preview {
//    SignIn()
//}


fileprivate func continueWith(_ string : String)-> some View {
    
    return Button {
        
    } label:{VStack{
        Image(string)
    }.frame(width: 54,height: 54).background(Color(red: 252/255, green: 243/255, blue: 246/255)).clipShape(Circle())
        .overlay{
        Circle().stroke(Color(red: 248/255, green: 55/255, blue: 88/255),lineWidth: 1)
    }}
    
}
