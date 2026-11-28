//
//  SplashInfo.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import SwiftUI

struct SplashInfo: View {
    @State var step: steps = .one
    @Binding var path: NavigationPath
    @EnvironmentObject var di: Di

    var body: some View {
NavigationStack{

            VStack(alignment: .center){
                
                HStack{
                    HStack(spacing: 0) {
                        Text("\(step.rawValue)").font(.system(size: 18)).foregroundStyle(.black)
                        Text("/3")
                            .font(.system(size: 18))
                            .fontWeight(.bold).foregroundStyle(.gray)
                    }.frame(width: 26,height: 22)
                    
                    Spacer()
                    NavigationLink{
                        SignIn(path: $path).navigationBarBackButtonHidden(true)
                    }label: {
                        Text("Skip").font(.system(size: 18)).fontWeight(.bold)
                    }
                }.frame(width: 341, height: 22)
                Spacer(minLength: 77)
                Image(step.content[0]).frame(width: 300,height: 300).animation(.interactiveSpring)
                VStack(alignment: .center){
                    Text(step.content[1]).font(.title).fontWeight(.bold)
                    Text(step.content[2]).multilineTextAlignment(.center).foregroundStyle(.gray).lineLimit(3).font(.system(size: 18))
                }.frame(width: 340, height: 111)
                Spacer(minLength: 77)
                
                HStack{
                    if step != .one{
                        Button{
                            step = step == .three ? .two : .one

                        }label: {
                            Text("Prev").bold().font(.system(size: 18))
                                .fontWeight(.bold).foregroundStyle(.gray)
                        }
                    }
                    Spacer()
                    PageControl(step: step)
                    Spacer()
                    if step != .three{
                        Button{
                            step = step == .one ? .two : .three
                        }label: {
                            Text("Next").bold().font(.system(size: 18))
                                .fontWeight(.bold).foregroundStyle(Color(red: 248/255, green: 55/255, blue: 88/255))
                        }
                    }
                    if step == .three {
                        NavigationLink {
                            SignIn( path: $path).navigationBarBackButtonHidden(true)
                        }label: {
                            Text("Get Started").bold().font(.system(size: 15))
                                .fontWeight(.bold).foregroundStyle(Color(red: 248/255, green: 55/255, blue: 88/255))
                        }
                        
                    }
                }.padding(.horizontal)
            }.foregroundStyle(.black).toolbar{
           
            }.toolbarVisibility(.visible, for: .statusBar).navigationBarTitleDisplayMode(.inline).navigationBarBackButtonHidden(true)

}

    }
    
}

//#Preview {
//    SplashInfo()
//}

struct PageControl: View {
    var step: steps = .one
    var body: some View {
        HStack{
            RoundedRectangle(cornerRadius: 100,style: .circular).frame(width:CGFloat(step.pageControlDots[0]),height: CGFloat(step.pageControlDots[1])).animation(.bouncy)
            
            RoundedRectangle(cornerRadius: 100,style: .circular).frame(width:CGFloat(step.pageControlDots[2]),height: CGFloat(step.pageControlDots[3])).animation(.bouncy)
            
            RoundedRectangle(cornerRadius: 100,style: .circular).frame(width:CGFloat(step.pageControlDots[4]),height: CGFloat(step.pageControlDots[5])).animation(.bouncy)
        }.frame(width: 80, height: 10)
         
    }
}
#Preview {
    PageControl()
}
enum steps: Int {
    case one = 1
    case two
    case three
    var content: [String] {
        switch self {
        case .one:
            ["fashion shop-rafiki 1","Choose Products", "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit."]
        case .two:
            ["Sales consulting-pana 1","Make Payment","Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",]
            
        case .three:
            ["Shopping bag-rafiki 1","Get Your Order","Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit."]
        }
    }
    
    var pageControlDots: [Int] {
        switch self {
        case .one:
            [40,8,10,10,10,10]
        case .two:
            [10,10,40,8,10,10]
            
        case .three:
            [10,10,10,10,40,8]
        }
    }
    
    
}
