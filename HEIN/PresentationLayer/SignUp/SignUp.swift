//
//  SignUp.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI

struct SignUp: View {
    @Binding var path: NavigationPath
    var body: some View {
        @State var username: String = ""
        @State var password: String = ""
        @State var isShown: Bool = false
        @FocusState  var isEmailFocused: Bool
        ScrollView{
            VStack(alignment: .leading,spacing: 0){
                
                Spacer(minLength: 63)
                Text("Create an\naccount")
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
                HStack{
                    Image("Lock")
                    TextField("Password", text: $username).keyboardType(.emailAddress).focused($isEmailFocused)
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
                        }.frame(maxWidth: .infinity)
                Spacer(minLength: 31)
                
                VStack(alignment: .trailing){ HStack{
                    Image("Lock")
                    TextField("Confirm Password", text: $username).keyboardType(.emailAddress).focused($isEmailFocused)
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
                  
               }.frame(maxWidth: .infinity)
                Spacer(minLength: 19)
                HStack{
                    Text("By clicking the Register button, you agree to the public offer").font(.system(size: 14)).foregroundStyle(.secondary)
                }.padding(.leading,32)
                Spacer(minLength: 38)
                Button {
                } label: {
                    HStack {
                        Text("Create Account")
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
                        Text("I Already Have an Acount").foregroundStyle(.secondary).font(.system(size:12)).padding(.trailing,5)
                        NavigationLink{
                            SignIn(path: $path).navigationBarBackButtonHidden(true)
                        }
                        label: {
                            Text("Login").underline(true,color: Color(red: 248/255, green: 55/255, blue: 88/255)).foregroundStyle(Color(red: 248/255, green: 55/255, blue: 88/255)).font(.system(size:12))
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
//
//#Preview {
//    SignUp()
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
