//
//  ProductMapper.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation
import CoreData
final class ProductMapper {
   static let shared = ProductMapper()
    func toProduct(dto: ProductDTO) -> Product {
        let product = Product(id: dto.id, title: dto.title, description: dto.description, price: dto.price, discountPercentage: dto.discountPercentage, rating: dto.rating, stock: dto.stock, brand: dto.brand, category: ProductCategory(slug: dto.category, name: dto.category), images: dto.images, thumbnail: dto.thumbnail, reviews:  toReviews(reviews: dto.reviews), dimensions: toProductDimention(dto: dto.dimensions), availability:availability(string: dto.availability) )
    return product
    
    }
    
    
    func toProducts(dto: [ProductDTO]) -> [Product] {
        var products: [Product] = []
        for p in dto {
            products.append(toProduct(dto: p))
        }
        return products
    }
    
    
    func toReviews(reviews: [ReviewDTO]) -> [ProductReview]{
        var pReviews : [ProductReview] = []
        for r in reviews {
            let pr = ProductReview(rating: r.rating, comment: r.comment, date: Date(), reviewerName: r.reviewerName)
            pReviews.append(pr)
        }
        return pReviews
        
    }
    
    
    
    func toProductDimention(dto: DimensionsDTO) -> ProductDimensions {
        return ProductDimensions(width: dto.width, height: dto.height, depth: dto.height)
    }
    func availability(string: String) -> ProductAvailability {
        switch string {
        case "inStock":
            return .inStock
        case "lowStock":
            return .lowStock
        case "outOfStock":
            return .outOfStock
        default:
            return .inStock
        }
        
    }
    
    
    
    func toCreateProductRequestDTO(dto: ProductInput ) -> CreateProductRequestDTO {
        
        
        
        let product = CreateProductRequestDTO(title: dto.title, price: String(dto.price), description: dto.description, category: "", thumbnail: dto.thumbnail)
        return product
    }
    
    func toUpdateProductRequestDTO(dto: ProductInput ) -> UpdateProductRequestDTO {
        
        let product = UpdateProductRequestDTO(title: dto.title, price: String(dto.price), description: dto.description, category: "", thumbnail: dto.thumbnail)
        return product

    }
    
}
