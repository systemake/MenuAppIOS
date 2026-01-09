//
//  LoginViewModel.swift
//  MenuApp
//
//  Created by Gian on 1/8/26.
//

import SwiftUI
import Combine

class LoginViewModel: ObservableObject {
    
    
    @Published var showError = false
    @Published var navigateToHome = false
    @Published var errorMessage = ""
    
    
    private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }
    
    

    func login(username: String, password: String) {
        
        let result = loginUseCase.execute(
                  username: username,
                  password: password
              )
        
        print("Username:", username)
        print("Password:", password)
        
        switch result {
        case .success:
            navigateToHome = true
            print("login correcto")
        case .failure:
            
            errorMessage = "Usuario o contraseña incorrectos"
            showError = true
        }
    }
}
