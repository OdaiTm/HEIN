//
//  GetStarted.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI

struct GetStarted: View {
    var body: some View {
        ZStack{
            Image("unsplash_fouVDmGXoPI").resizable().frame(maxWidth: .infinity,maxHeight: .infinity).ignoresSafeArea()
            LinearGradient(
                colors: [
                    .black.opacity(0.7),
                    .clear
                ],
                startPoint: .bottom,
                endPoint: .top
            ).ignoresSafeArea()
            VStack(){
                Spacer(minLength: 552)
                VStack{
                    Text("You want\n Authentic, here\n you go!").foregroundStyle(.white).font(.system(size: 34)).lineLimit(3).multilineTextAlignment(.center)
                    Spacer(minLength: 14)
                    Text("Find it here, buy it now!").foregroundStyle(.white)
                }
                Button {
                } label: {
                    HStack {
                        Text("Get Started")
                            .foregroundStyle(.white).bold().font(.system(size: 20))
                    }
                    .frame(width: 279, height: 55)
                    .background(Color(red: 248/255, green: 55/255, blue: 88/255)).clipShape(RoundedRectangle(cornerRadius: 10)).overlay{
                        RoundedRectangle(cornerRadius: 10).stroke(Color(red: 248/255, green: 55/255, blue: 88/255))
                    }
                    .frame(maxWidth: .infinity)
                }
            }.frame(maxWidth: .infinity).overlay{
              
            }
        }
    }
}

#Preview {
    GetStarted()
}
