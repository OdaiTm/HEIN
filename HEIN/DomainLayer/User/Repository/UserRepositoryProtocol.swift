//
//  UserRepositoryProtocol.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import Foundation

protocol UserRepositoryProtocol {
    func login(username: String , password: String) async throws -> User
    
    func getCurrentUser(accsessToken: String) async throws -> User
    
    func refreshAuthSession(refreshToken: String) async throws -> RefreshTokenDto
    
    func getSavedAccessToken() throws -> String?

    func getSavedRefreshToken() throws -> String?

    func logout() throws
}
