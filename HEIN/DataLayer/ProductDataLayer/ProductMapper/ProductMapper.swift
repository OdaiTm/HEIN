//
//  ProductMapper.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation
internal import CoreData
final class ProductMapper {
   static let shared = ProductMapper()
    func toProduct(dto: ProductDTO) -> Product {
        let product = Product(id: dto.id, title: dto.title, description: dto.description, price: dto.price, discountPercentage: dto.discountPercentage, rating: dto.rating, tags: dto.tags, stock: dto.stock, brand: dto.brand ?? "", category: ProductCategory(slug: dto.category, name: dto.category), images: dto.images, thumbnail: dto.thumbnail, reviews:  toReviews(reviews: dto.reviews), dimensions: toProductDimention(dto: dto.dimensions), availability:availability(string: dto.availability ?? ""),
            sku: dto.sku ?? "",
            returnPolicy: dto.returnPolicy ?? "",
            shippingInformation: dto.shippingInformation ?? "",
            warrantyInformation: dto.warrantyInformation ?? ""
        )
    return product
    
    }
     static func decodeStrings(from data: Data?) -> [String] {
        guard let data else { return [] }

        return (try? JSONDecoder().decode([String].self, from: data)) ?? []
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
            let pr = ProductReview(rating: r.rating, comment: r.comment, date: r.date, reviewerName: r.reviewerName)
            pReviews.append(pr)
        }
        return pReviews
        
    }
    
    
    
    func toProductDimention(dto: DimensionsDTO) -> ProductDimensions {
        return ProductDimensions(width: dto.width, height: dto.height, depth: dto.height)
    }
    
    func toLocalProductDimentionDC(
        dto: DimensionsDTO,
        context: NSManagedObjectContext
    ) -> LocalDimensionsDC {

        let d = LocalDimensionsDC(context: context)

        d.width = dto.width
        d.height = dto.height
        d.depth = dto.depth

        return d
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
    
    func toLocalReviewDC(
        dto: ReviewDTO,
        context: NSManagedObjectContext
    ) -> LocalReviewDC {

        let review = LocalReviewDC(context: context)

        review.rating = Int64(dto.rating)
        review.comment = dto.comment
        review.date = dto.date
        review.reviewerName = dto.reviewerName
        review.reviewerEmail = dto.reviewerEmail

        return review
    }
//
//    func toCreateProductRequestDTO(dto: ProductInput ) -> CreateProductRequestDTO {
//        
//        let product = CreateProductRequestDTO(title: dto.title ?? "", price: dto.price ?? 0.0, description: dto.description ?? "" , category: dto.category ?? "", thumbnail: dto.thumbnail ?? "")
//        return product
//    }
//    
//    func toUpdateProductRequestDTO(dto: ProductInput ) -> UpdateProductRequestDTO {
//        
//        let product = UpdateProductRequestDTO(title: dto.title, price: dto.price, description: dto.description, category: dto.category, thumbnail: dto.thumbnail)
//        return product
//
//    }
    
    
    
    static func toEntity(
           _ product: Product,
           context: NSManagedObjectContext
       ) -> LocalProductDC {

           let entity = LocalProductDC(context: context)
           entity.id = Int64(product.id)
           entity.title = product.title
           entity.productDescription = product.description
           entity.brand = product.brand
           entity.category = product.category.name
           entity.price = product.price
           entity.discountPercentage = product.discountPercentage
           entity.rating = product.rating
           entity.stock = Int64(product.stock)
           entity.availability = product.availability.rawValue
           entity.minimumOrderQuantity = 0
           entity.weight = Int64(product.dimensions.width)
           entity.sku = product.sku
           entity.returnPolicy = product.returnPolicy
           entity.shippingInformation = product.shippingInformation
           entity.warrantyInformation = product.warrantyInformation
           entity.thumbnail = product.thumbnail
           entity.images = try? JSONEncoder().encode(product.images)
           entity.tags = try? JSONEncoder().encode(product.tags)

           return entity
       }

      

    static func toDomain(_ entity: LocalProductDC) -> Product {
        Product(
            id: Int(entity.id),
            title: entity.title ?? "",
            description: entity.productDescription ?? "",
            price: entity.price,
            discountPercentage: entity.discountPercentage,
            rating: entity.rating,
            tags: decodeStrings(from: entity.tags),
            stock: Int(entity.stock),
            brand: entity.brand!,
            category: ProductCategory(slug: entity.category ?? "", name: entity.category ?? ""),
            images: decodeStrings(from: entity.images),
            thumbnail: entity.thumbnail ?? "",
            reviews: [],
            dimensions: ProductDimensions(width: entity.dimensions!.width, height: entity.dimensions!.height, depth: entity.dimensions!.depth),  
            availability: shared.availability(string: entity.availability! ),
            sku: entity.sku ?? "",
            returnPolicy: entity.returnPolicy ?? "",
            shippingInformation: entity.shippingInformation ?? "", warrantyInformation: entity.warrantyInformation ?? ""
            
        )
    }
    
    
    
    
}
