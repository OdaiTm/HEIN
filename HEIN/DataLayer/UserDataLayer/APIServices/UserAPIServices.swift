//
//  UserAPIServices.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import Foundation

class UserAPIServices {

    init(){}
    
    let baseUrl: String = "https://dummyjson.com/auth/"
    
    func login(user: LoginDto) async throws -> UserDto{
        guard let url = URL(string: "\(baseUrl)login") else {
            throw NetworkError.unknown
        }
        do{
            let productData = try JSONEncoder().encode(user)
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.allHTTPHeaderFields = [
                "Content-Type" : "application/json"
            ]
            request.httpBody = productData
            let (data,res) = try await URLSession.shared.data(for: request)
            
            guard res is HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            let logedInUser = try JSONDecoder().decode(UserDto.self,from: data)
            
            return logedInUser
        }catch{
            throw error
        }
        
    }
    
    func getCurrentUser(accessToken: String) async throws -> UserDto {

        guard let url = URL(string: "\(baseUrl)auth/me") else {
            throw NetworkError.invalidURL
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue(
            "Bearer \(accessToken)",
            forHTTPHeaderField: "Authorization"
        )
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )
        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }

            let user = try JSONDecoder().decode(UserDto.self, from: data)

            return user

        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.notFound
        }
    }
    
    func refreshAuthSession(refreshToken: String) async throws -> RefreshTokenDto {

        guard let url = URL(string: "\(baseUrl)auth/refresh") else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)

        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let body: [String: Any] = [
            "refreshToken": refreshToken,
            "expiresInMins": 30
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }

            let result = try JSONDecoder().decode(
                RefreshTokenDto.self,
                from: data
            )

            return result

        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.notFound
        }
    }
    
    
    
    
    
    
}
