//
//  AuthService.swift
//  MenuApp
//
//  Created by Gian on 1/8/26.
//
class AuthService {

    func login(
        username: String,
        password: String
    ) -> Bool {

        // Simulación de API
        return username == "adm" && password == "adm"
    }
}
