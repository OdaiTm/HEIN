//
//  ReviewDTO.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct ReviewDTO: Decodable {
    
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
    let reviewerEmail: String
}
