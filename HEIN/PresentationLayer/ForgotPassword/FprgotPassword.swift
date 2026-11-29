//
//  FprgotPassword.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI
struct FprgotPassword: View {
    var body: some View {
        @State var username: String = ""
        @EnvironmentObject var di: Di

    
        @FocusState  var isEmailFocused: Bool
        ScrollView{
            VStack(alignment: .leading,spacing: 0){
                
                Spacer(minLength: 63)
                Text("Forgot\nPassword?")
                    .foregroundStyle(.primary)
                    .font(.system(size: 36))
                    .bold()
                    .lineLimit(2)
                    .frame(width: 185, height: 86)
                    .multilineTextAlignment(.leading).padding(.leading,32)
                
                
                Spacer(minLength: 36)
            HStack{
                Image("Mail")
                TextField("Enter your email address", text: $username).keyboardType(.emailAddress).focused($isEmailFocused)
            }
                
            .padding()
            .frame(width: 317, height: 55)
            .background(Color(uiColor: .secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay{
                
                    RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.659, green: 0.659, blue: 0.663))
                }.frame(maxWidth: .infinity)
                Spacer(minLength: 19)
                HStack{
                    Text("* We will send you a message to set or reset your new password").font(.system(size: 14)).foregroundStyle(Color(uiColor: .secondarySystemBackground))
                }.frame(width: 282, height: 48).padding(.leading,32)
                Spacer(minLength: 38)
                Button {
                    // the api did not provide this function
                } label: {
                    HStack {
                        Text("Submit")
                            .foregroundStyle(.white).bold().font(.system(size: 20))
                    }
                    .frame(width: 317, height: 55)
                    .background(Color(red: 248/255, green: 55/255, blue: 88/255)).clipShape(RoundedRectangle(cornerRadius: 10)).overlay{
                        RoundedRectangle(cornerRadius: 10).stroke(Color(red: 248/255, green: 55/255, blue: 88/255))
                    }
                    .frame(maxWidth: .infinity)
                }
                
                Spacer(minLength: 75)
                
          
               Spacer()
                
            }.frame(maxWidth: .infinity)
        }.onTapGesture {
            isEmailFocused = false
        }.scrollIndicators(.hidden)

    }
}

#Preview {
    FprgotPassword()
}


fileprivate func continueWith(_ string : String)-> some View {
    
    return Button {
        
    } label:{VStack{
        Image(string)
    }.frame(width: 54,height: 54).background(Color(red: 252/255, green: 243/255, blue: 246/255)).clipShape(Circle())
        .overlay{
        Circle().stroke(Color(red: 248/255, green: 55/255, blue: 88/255),lineWidth: 1)
    }}
    
}
