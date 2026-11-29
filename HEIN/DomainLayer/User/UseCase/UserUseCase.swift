//
//  UserUseCase.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import Foundation

struct UserUseCase {
    
    private var userRepository: UserRepositoryProtocol
    init(userRepository: UserRepositoryProtocol) {
        self.userRepository = userRepository
    }
    
    func login(username: String , password: String) async throws ->User {
    
        do{
            let user =  try await userRepository.login(username: username, password: password)
            return user
        }catch {
            throw error
        }

    }
    
    func getCurrentLogedInUser()async throws ->User {
        
        do{
            let at = try getSavedAccessToken()
            guard let at = at
                    else {
                throw NetworkError.notFound
            }
            let user = try await getCurrentUser(accsessToken: at)
            return user
            
        }catch{
            throw error
        }

    }
    
    
    func getCurrentUser(accsessToken: String) async throws ->User {
        do{
            let user =  try await userRepository.getCurrentUser(accsessToken: accsessToken)
            return user
        }catch {
            throw error
        }
    }
    
    func refreshAuthSession(refreshToken: String) async throws ->RefreshTokenDto {
        do{
            let user =  try await userRepository.refreshAuthSession(refreshToken: refreshToken)
            return user
        }catch {
            throw error
        }
    }
    
    
    
    
    
    func getSavedAccessToken() throws -> String?{
        do{
           let st = try userRepository.getSavedAccessToken()
            return st
        }catch {
            throw error
        }
    }

    func getSavedRefreshToken() throws -> String?{
        do{
            let srt = try   userRepository.getSavedRefreshToken()
            return srt
        }catch{
            throw error

        }
    }

    func logout() throws{
        do{
           try userRepository.logout()
        }catch{
            throw error

        }
    }
    
    
    
    
    
    
    
    
}
