//
//  LoginUseCase.swift
//  MenuApp
//
//  Created by Gian on 1/8/26.
//

class LoginUseCase {

    private let repository: AuthRepository

    init(repository: AuthRepository) {
        self.repository = repository
    }

    func execute(
        username: String,
        password: String
    ) -> Result<User, AuthError> {
        repository.login(username: username, password: password)
    }
}
