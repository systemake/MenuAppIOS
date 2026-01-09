//
//  ContentView.swift
//  MenuApp
//
//  Created by Gian on 1/7/26.
//

import SwiftUI

struct ContentView: View {
    @State private var username = "adm"
    @State private var password = "adm"
    @StateObject private var viewModel : LoginViewModel
    
    
    
    init() {
        let service = AuthRemoteService()
        let repository = AuthRepositoryImpl(service: service)
        let useCase = LoginUseCase(repository: repository)
        _viewModel = StateObject(
            wrappedValue: LoginViewModel(loginUseCase: useCase)
        )
    }
    
    
    var body: some View {
        
        NavigationStack {
            
        VStack {
            Text("Login").font(.title).foregroundColor(Color.black)
                .padding()
            
            TextField("Usuario", text: $username)
                .textFieldStyle(.roundedBorder)
                .padding()
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
                .padding()
            
            Button("Ingresar") {
                
                viewModel.login(username: username, password: password)
                print("Click")
            }
            
           
            
        }
        .padding()
            
            
        .navigationDestination(
            isPresented: $viewModel.navigateToHome
        ) {
            HomeView()
        }
            
        }
       
        
        
        .alert(
            "Error",
            isPresented: $viewModel.showError
        ) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage)
        }
    }
  
   
}

struct Practice:  View {
    var body: some View {
        
        VStack{
            HStack{
                
                Rectangle().foregroundColor(.blue).frame(height: 100)
                Rectangle().foregroundColor(.orange).frame(height: 100)
                Rectangle().foregroundColor(.yellow).frame(height: 100)
              
            }
            Rectangle().foregroundColor(.orange).frame(height: 100)
            HStack{
                Circle().foregroundColor(.green)
                Rectangle().foregroundColor(.black)
                Circle().foregroundColor(.purple)
              
            }
            Rectangle().foregroundColor(.orange).frame(height: 100)
            HStack{
                
                Rectangle().foregroundColor(.blue).frame(height: 100)
                Rectangle().foregroundColor(.orange).frame(height: 100)
                Rectangle().foregroundColor(.yellow).frame(height: 100)
              
            }
            
        }.background(.red)
       
    }
}

struct HomeView: View {
    var body: some View {
        Text("Bienvenido 🎉")
            .font(.largeTitle)
    }
}


#Preview {
    Practice()
}
