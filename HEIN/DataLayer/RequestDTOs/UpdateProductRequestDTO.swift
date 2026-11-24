//
//  UpdateProductRequestDTO.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation
struct UpdateProductRequestDTO: Encodable {
    
    let title: String?
    let price: String?
    let description: String?
    let category: String?
    let thumbnail: String?
}
