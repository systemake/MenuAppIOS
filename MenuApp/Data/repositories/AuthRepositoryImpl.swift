//
//  AuthRepositoryImpl.swift
//  MenuApp
//
//  Created by Gian on 1/8/26.
//

class AuthRepositoryImpl: AuthRepository {

    private let service: AuthRemoteService

    init(service: AuthRemoteService) {
        self.service = service
    }

    func login(
        username: String,
        password: String
    ) -> Result<User, AuthError> {

        if service.login(username: username, password: password) {
            return .success(User(username: username))
        } else {
            return .failure(.invalidCredentials)
        }
    }
}
