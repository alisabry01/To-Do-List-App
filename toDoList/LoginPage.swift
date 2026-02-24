//
//  login.swift
//  toDoList
//
//  Created by Ali Sabry on 29/01/2026.
//

import SwiftUI

struct LoginPage: View {
    
    enum loginField{
        case email
        case password
    }
    
    @State private var email: String = ""
    @State private var password: String = ""
    @FocusState private var selectedField: loginField?
    @State private var myError: MyError? = nil
    @State private var isAlertShown: Bool = false
    
    var body: some View {
        
        VStack{
            Image(.trueIcon)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .padding(.top)
                .offset(x: 20)
            
            Text("TO Do List")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .bold()
                .foregroundStyle(LinearGradient(colors: [Color.green, Color.mint], startPoint: .leading, endPoint: .trailing))
                .fontDesign(Font.Design.serif)
                //.shadow(radius: 10)
                .padding(.bottom, 20)
        }
        
        VStack(alignment: .leading){
            Text("E-mail")
                .font(.headline)
                .shadow(radius: 10)
                .padding(.horizontal)
            TextField("Enter yout E-mail", text: $email)
                .textFieldStyle(.roundedBorder)
                .shadow(radius: 100)
                .padding(.horizontal)
                .keyboardType(.emailAddress)
                .textContentType(.emailAddress)
                .autocapitalization(.none)
                .autocorrectionDisabled(true)
                .submitLabel(.next)
                .onSubmit{
                    print(email)
                    selectedField = .password
                }
                .focused($selectedField, equals: .email)
                .onAppear{
                    selectedField = .email
                }
            
        }
        
        VStack(alignment: .leading){
            Text("Password")
                .font(.headline)
                .shadow(radius: 10)
                .padding(.horizontal)
            SecureField("Enter your strong password", text: $password)
                .textFieldStyle(.roundedBorder)
                .shadow(radius: 100)
                .padding(.horizontal)
                .submitLabel(.next)
                .onSubmit{
                    print(password)
                }
                .focused($selectedField, equals: .password)
        }
        
        VStack(alignment:.center){
            Button{
                isAlertShown = true
                if email.isEmpty && password.isEmpty {
                    myError = .emptyEmailAndPassword
                    isAlertShown = true
                } else if email.isEmpty {
                    myError = .emptyEmail
                    isAlertShown = true
                } else if password.isEmpty {
                    myError = .emptyPassword
                    isAlertShown = true
                } else {
                    myError = nil
                    // Proceed with login
                }
            }label: {
                RoundedRectangle(cornerRadius: 50)
                    .foregroundStyle(LinearGradient(colors: [Color.green, Color.mint], startPoint: .leading, endPoint: .trailing))
                    .frame(width: 300, height:50)
                    .shadow(radius: 10)
                    .overlay{
                        Text("Log in")
                            .foregroundStyle(.white)
                            .font(.title2)
                            .bold()
                        
                    }
            }
            .padding(.top)
            .alert(isPresented: $isAlertShown, error: myError) {error in
                
            }message: {
                error in
                Text (error.errorDescription!)
            }
            
            Text ("or")
                .font(.callout)
                .bold()
                .padding()
            
            Button{
                print ("go to next padge")
            }label: {
                RoundedRectangle(cornerRadius: 50)
                    .foregroundStyle(.white)
                    .frame(width: 300, height:50)
                    .shadow(radius: 10)
                    .overlay{
                        HStack{
                            Image("googleLogo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 20, height: 20)
                                .padding()
                            Text("Continue with Google")
                                .foregroundStyle(LinearGradient(colors: [Color.black, Color.gray], startPoint: .leading, endPoint: .trailing))
                                .font(.callout)
                                .bold()
                                .padding()
                        }
                    }
            }
            
            Button{
                print ("go to next padge")
            }label: {
                RoundedRectangle(cornerRadius: 50)
                //.foregroundStyle(LinearGradient(colors: [Color.black, Color.gray], startPoint: .leading, endPoint: .trailing))
                    .foregroundStyle(.black)
                    .frame(width: 300, height:50)
                //.buttonBorderShape(.capsule)
                    .shadow(radius: 10)
                    .overlay{
                        HStack{
                            Image(systemName:"apple.logo")
                                .resizable()
                                .tint(.white)
                                .scaledToFit()
                                .frame(width: 20, height: 20)
                                .padding()
                            Text("Continue with Apple")
                            //.foregroundStyle(.white)
                                .foregroundStyle(LinearGradient(colors: [Color.white, Color.gray], startPoint: .leading, endPoint: .trailing))
                                .font(.callout)
                                .bold()
                                .padding()
                        }
                    }
            }
            HStack{
                Text("Don't have an account?")
                    .font(.callout)
                    .padding(.trailing)
                Button{
                    
                }label:{
                    Text("Sign up")
                        .tint(.green)
                }
                
            }
        }
    }
}
enum MyError: LocalizedError {
    case emptyEmail
    case emptyPassword
    case emptyUsername
    case emptyAge
    case emptyEmailAndPassword

    var errorTitle: String? {
        switch self {
        case .emptyEmail:
            "Invalid Email"
        case .emptyPassword:
            "Invalid Password"
        case .emptyUsername:
            "Invalid User Name"
        case .emptyAge:
            "Invalid Age"
        case .emptyEmailAndPassword:
            "Invalid Email and Password"
        }
    }

    var errorDescription: String? {
        switch self {
        case .emptyEmail:
            "Please enter your email address."
        case .emptyPassword:
            "Please enter your password."
        case .emptyUsername:
            "Please enter your User Name."
        case .emptyAge:
            "Please enter your Age."
        case .emptyEmailAndPassword:
            "Please enter both your email and password."
        }
    }
}


#Preview {
    LoginPage()
}
