//
//  welcomPage.swift
//  toDoList
//
//  Created by Ali Sabry on 29/01/2026.
//

import SwiftUI
import Combine

struct WelcomePage: View {
    @State private var currentPage: Int = 0
    private var buttonColor: String = ""
    private var orginzeTaskLogo: some View {
        VStack {
            Image(systemName: "checkmark.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .foregroundStyle(.green)
                .symbolRenderingMode(.hierarchical)
                .padding()
                
            
            Text("Organize Tasks")
                .font(.title3)
                .fontDesign(Font.Design.rounded)
                .bold()
            
            Text("Categorize your daily tasks into five life areas")
                .multilineTextAlignment(.center)
                .font(.callout)
                .foregroundStyle(.gray)
                .fontWeight(.regular)
                .padding()
        }.padding(.horizontal,20)
    }
    private var trackProgressLogo: some View {
        VStack {
            Image(systemName: "chart.line.uptrend.xyaxis.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .foregroundStyle(.green)
                .symbolRenderingMode(.hierarchical)
                .padding()
            
            Text("Track Progress")
                .font(.title3)
                .fontDesign(Font.Design.rounded)
                .bold()
            
            Text("Visualize your achievements over time")
                .multilineTextAlignment(.center)
                .font(.callout)
                .foregroundStyle(.gray)
                .fontWeight(.regular)
                .padding()
        }.padding(.horizontal, 20)
    }
    private var planAheadLogo: some View {
        VStack {
            Image(systemName: "calendar.badge.checkmark")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .foregroundStyle(.green)
                .symbolRenderingMode(.hierarchical)
                .padding()
            
            Text("Plan Ahead")
                .font(.title3)
                .fontDesign(Font.Design.rounded)
                .bold()
            
            Text("Schedule tasks and never miss a deadline")
                .multilineTextAlignment(.center)
                .font(.callout)
                .foregroundStyle(.gray)
                .fontWeight(.regular)
                .padding()
        }.padding(.horizontal, 20)
    }
    var body: some View {

        VStack(alignment: .center){
            Image(.trueIcon)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100, alignment:.center)
                .offset(x: 20)
            
            HStack(alignment: .center){
                Text("Welcome to")
                    .font(.title3)
                    .fontDesign(Font.Design.rounded)
                    .bold()
                Text("To-Do List")
                    .font(.title2)
                    .fontDesign(Font.Design.serif)
                    .foregroundStyle(LinearGradient(colors: [Color.green, Color.mint], startPoint: .leading, endPoint: .trailing))
                    .bold()
                    .shadow(radius: 20)
                    .fontWeight(.heavy)
            }.padding(.bottom, 20)
            
            Text("This is a daily task manager that improves your life and lets you track progress across all areas of your life.")
                .multilineTextAlignment(.center)
                .font(.callout)
                .foregroundStyle(.gray)
                .fontWeight(.regular)
                .padding(.bottom)
            
            RoundedRectangle(cornerRadius: 80)
                .fill(.white)
                .frame(width: 300, height: 300)
                .shadow(radius: 300)
                .padding(.top)
                
                .overlay {
                    TabView(selection: $currentPage) {
                        orginzeTaskLogo
                            .tag(0)
                        trackProgressLogo
                            .tag(1)
                        planAheadLogo
                            .tag(2)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .always))
                    .indexViewStyle(.page(backgroundDisplayMode:.always))
                    .onAppear {
                        UIPageControl.appearance().currentPageIndicatorTintColor = UIColor.systemGreen
                        UIPageControl.appearance().pageIndicatorTintColor = UIColor.systemGray3
                    }
                }
            .onReceive(Timer.publish(every: 3.0, on: .main, in: .common).autoconnect()) { _ in
                    withAnimation(.easeInOut) {
                        currentPage = (currentPage + 1) % 3
                    }
                }
            
            Button{
                print ("go to next padge")
            }label: {
                RoundedRectangle(cornerRadius: 50)
                    .foregroundStyle(LinearGradient(colors: [Color.green, Color.mint], startPoint: .leading, endPoint: .trailing))
                    .frame(width: 300, height:50)
                    .shadow(radius: 10)
                    .padding(20)
                    .overlay{
                        Text("Get Started")
                            .foregroundStyle(.white)
                            .font(.title2)
                            .bold()
                        
                    }
            }.padding(.top)
            
            Text("Start your journey to better productivity")
                .font(.caption)
                .padding(.bottom)
                .foregroundStyle(.gray)
                .fontWeight(.regular)
                
        }.padding(.horizontal, 30)
    }
}

#Preview {
    WelcomePage()
}

