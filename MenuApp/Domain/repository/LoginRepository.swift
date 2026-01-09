//
//  LoginRepository.swift
//  MenuApp
//
//  Created by Gian on 1/8/26.
//
protocol AuthRepository {
    func login(username: String, password: String) -> Result<User, AuthError>
}
enum AuthError: Error {
    case invalidCredentials
}
