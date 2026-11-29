//
//  UserRepository.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import Foundation

class UserRepository: UserRepositoryProtocol {

    let apiServics: UserAPIServices

    private let keychain = KeychainManager.shared

    init(apiServics: UserAPIServices) {
        self.apiServics = apiServics
    }

    func login(username: String, password: String) async throws -> User {
        do {
            let u = try await apiServics.login(
                user: LoginDto(username: username, password: password)
            )

            let user = User(
                id: u.id!,
                username: u.username!,
                email: u.email!,
                firstName: u.firstName!,
                gender: u.gender!,
                image: u.image!,
                accessToken: u.accessToken!,
                refreshToken: u.refreshToken!
            )

            try keychain.save(user.accessToken, for: "accessToken")
            try keychain.save(user.refreshToken, for: "refreshToken")

            return user

        } catch {
            throw error
        }
    }

    func getCurrentUser(accsessToken: String) async throws -> User {
        do {
            let u = try await apiServics.getCurrentUser(
                accessToken: accsessToken
            )

           
            guard let id = u.id
                    else {
                throw NetworkError.notFound
            }
            return User(
                id: u.id!,
                username: u.username!,
                email: u.email!,
                firstName: u.firstName!,
                gender: u.gender!,
                image: u.image!,
                accessToken: accsessToken,
                refreshToken: accsessToken
            )

        } catch {
            throw error
        }
    }

    func refreshAuthSession(refreshToken: String) async throws -> RefreshTokenDto {
        do {
            let u = try await apiServics.refreshAuthSession(
                refreshToken: refreshToken
            )
            try keychain.save(u.accessToken, for: "accessToken")
            try keychain.save(u.refreshToken, for: "refreshToken")

            return u

        } catch {
            throw error
        }
    }


    func getSavedAccessToken() throws -> String? {
        try keychain.get("accessToken")
    }


    func getSavedRefreshToken() throws -> String? {
        try keychain.get("refreshToken")
    }


    func logout() throws {
        try keychain.deleteAllTokens()
    }
}
