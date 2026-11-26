//
//  UserDto.swift
//  HEIN
//
//  Created by Odai Tmrawe on 26/11/2026.
//

import Foundation

struct UserDto: Codable {
    let id: Int?
    let username: String?
    let email: String?
    let firstName: String?
    let gender: String?
    let image: String?
    let accessToken: String?
    let refreshToken: String?
    
}
