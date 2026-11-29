//
//  Profile.swift
//  HEIN
//
//  Created by Odai Tmrawe on 29/11/2026.
//

import SwiftUI

struct Profile: View {
    @EnvironmentObject var di: Di
    @State var email: String = ""
    @State var password: String = ""
    @Binding var path: NavigationPath
    var body: some View {
        ScrollView{

        VStack(alignment: .leading){
            HStack(alignment: .center){
                AsyncImage(url: URL(string: di.user.image)).frame(width: 103, height: 98).clipShape(RoundedRectangle(cornerRadius: 100))
            }.frame(maxWidth: .infinity).padding(.top,31)

            Text("Personal Details").foregroundStyle(.primary).bold().font(.system(size:16)).padding(.top,28).padding(.horizontal,16)
            Text("Email Address").foregroundStyle(.primary).font(.system(size:12)).padding(.top,20).padding(.horizontal,16)
            
            TextField("", text: $email).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            Text("Password").foregroundStyle(.primary).font(.system(size:12)).padding(.top,28).padding(.horizontal,16)
           
            TextField("", text: $password).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            NavigationLink{
                
            }label: {
                Text("change Password").foregroundStyle(.red).underline(true).font(.system(size: 12)).frame(maxWidth: .infinity,alignment: .trailing).padding(.top,14)
            }
            
            
            Divider().padding(.top,36).padding(.horizontal,16).foregroundStyle(Color(uiColor: .separator))
            
            
            Text("Business Address Details").foregroundStyle(.primary).bold().font(.system(size:16)).padding(.top,34).padding(.horizontal,16)
            
            
            Text("Pincode").foregroundStyle(.primary).font(.system(size:12)).padding(.top,20).padding(.horizontal,16)
            
            TextField("", text: $email).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            Text("Address").foregroundStyle(.primary).font(.system(size:12)).padding(.top,28).padding(.horizontal,16)
           
            TextField("", text: $password).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            Text("State").foregroundStyle(.primary).font(.system(size:12)).padding(.top,28).padding(.horizontal,16)
           
            TextField("", text: $password).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            
            
            Text("Country").foregroundStyle(.primary).font(.system(size:12)).padding(.top,28).padding(.horizontal,16)
           
            TextField("", text: $password).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            Divider().padding(.top,36).padding(.horizontal,16).foregroundStyle(Color(uiColor: .separator))

            
            
            Text("Bank Account Details").foregroundStyle(.primary).bold().font(.system(size:16)).padding(.top,34).padding(.horizontal,16)
            
            
            Text("Bank Account Number").foregroundStyle(.primary).font(.system(size:12)).padding(.top,20).padding(.horizontal,16)
            
            TextField("", text: $email).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            Text("Account Holder’s Name").foregroundStyle(.primary).font(.system(size:12)).padding(.top,28).padding(.horizontal,16)
           
            TextField("", text: $password).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            Text("IFSC Code").foregroundStyle(.primary).font(.system(size:12)).padding(.top,28).padding(.horizontal,16)
           
            TextField("", text: $password).padding(16).frame(width: 327, height: 48).clipShape(RoundedRectangle(cornerRadius: 8)).overlay{
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            }.padding(.top, 15).padding(.horizontal,16)
            
            
            
            NavigationLink{
                Home(path: $path).navigationBarBackButtonHidden(true)
            }label: {
                Text("Save").foregroundStyle(.windowBackground).font(.system(size: 16)).frame(width: 327, height: 52,alignment: .center).background(.red).clipShape(RoundedRectangle(cornerRadius: 8))
            }.frame(maxWidth: .infinity).padding(.top, 34)
            
            
            
            
        }.onAppear() {
            email = di.user.email
            password = "*********"
        }




    }}
}

#Preview {
//    Profile()
}
