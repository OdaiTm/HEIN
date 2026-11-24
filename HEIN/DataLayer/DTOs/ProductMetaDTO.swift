//
//  ProductMetaDTO.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation

struct ProductMetaDTO: Decodable {
    
    let createdAt: String
    let updatedAt: String
    let barcode: String
    let qrCode: String 
}
