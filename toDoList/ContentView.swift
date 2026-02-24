//
//  ContentView.swift
//  To Do List
//
//  Created by Ali Sabry on 28/01/2026.
//

import SwiftUI

struct ContentView: View {
    
        @State var isAnimate = false
        @State var imageAppear = "planIcon"
        var body: some View {
            
            ZStack{
                LinearGradient(gradient: Gradient(colors: [Color.blue, Color.mint]), startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                VStack{
                    Image(imageAppear)
                        .resizable()
                        .frame(width: 100, height: 100)
                        .padding()
                        .offset(x: isAnimate ? 15: -200, y: 0)
                        .animation(Animation.easeInOut(duration: 3), value: isAnimate)
                        .onAppear {
                            isAnimate = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                withAnimation(.easeInOut) {
                                    imageAppear = "trueIcon"
                                }
                            }
                            
                        }
                    
                    Text("TO Do List")
                        .font(.largeTitle)
                        .fontWeight(.heavy)
                        .bold()
                        .foregroundStyle(.white)
                        .fontDesign(Font.Design.serif)
                        .shadow(radius: 10)
                        .padding()
                    
                    Text("your daily companion")
                        .font(.callout)
                        .foregroundStyle(.regularMaterial)
                        .fontWeight(.regular)
                        .bold()
                        .padding(.bottom)
                    
                }
            }
        }

    }

#Preview {
    ContentView()
}
