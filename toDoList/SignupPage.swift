//
//  signup.swift
//  toDoList
//
//  Created by Ali Sabry on 04/02/2026.
//

import SwiftUI

struct SignupPage: View {
    enum loginField{
        case name
        case email
        case age
        case password
    }
    
    @FocusState private var selectedField: loginField?
    
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var age: Int? = nil
    @State private var password: String = ""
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
                    Text("User Name")
                        .font(.headline)
                        .shadow(radius: 10)
                        .padding(.horizontal)
                    TextField("Enter your name", text: $name)
                        .textFieldStyle(.roundedBorder)
                        .shadow(radius: 100)
                        .padding(.horizontal)
                        .keyboardType(.alphabet)
                        .textContentType(.name)
                        .autocapitalization(.words)
                        .autocorrectionDisabled(true)
                        .submitLabel(.next)
                        .onSubmit{
                            print(name)
                            selectedField = .email
                        }
                        .focused($selectedField, equals: .name)
                        .onAppear{
                            selectedField = .name
                        }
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
                            selectedField = .age
                        }
                        .focused($selectedField, equals: .email)
                    
                }
                
                VStack(alignment: .leading){
                    Text("Age")
                        .font(.headline)
                        .shadow(radius: 10)
                        .padding(.horizontal)
                    TextField("Enter your age", value: $age, format: .number)
                        .textFieldStyle(.roundedBorder)
                        .shadow(radius: 100)
                        .padding(.horizontal)
                        .keyboardType(.numberPad)
                        .submitLabel(.next)
                        .onSubmit{
                            print(age as Any)
                            selectedField = .password
                        }
                        .focused($selectedField, equals: .age)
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
                        }else if age == nil {
                            myError = .emptyAge
                            isAlertShown = true
                        }else if name.isEmpty {
                            myError = .emptyUsername
                            isAlertShown = true
                        }else {
                            myError = nil
                            // Proceed with login
                        }
                    }label: {
                        RoundedRectangle(cornerRadius: 50)
                            .foregroundStyle(LinearGradient(colors: [Color.green, Color.mint], startPoint: .leading, endPoint: .trailing))
                            .frame(width: 300, height:50)
                            .shadow(radius: 10)
                            .overlay{
                                Text("Sign up")
                                    .foregroundStyle(.white)
                                    .font(.title2)
                                    .bold()
                            }
                    }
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
                                    //.foregroundStyle(.white)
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
                    Text("Already have an account?")
                        .font(.callout)
                        .padding(.trailing)
                    Button{
                        
                    }label:{
                        Text("Log in")
                            .tint(.green)
                    }
                    
                }
        }
    }
}


#Preview {
    SignupPage()
}
