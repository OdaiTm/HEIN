//
//  CoreDataManager.swift
//  HEIN
//
//  Created by Odai Tmrawe on 25/11/2026.
//

import Foundation
internal import CoreData
final class CoreDataManager {
    static let shared = CoreDataManager()
    let dc: DataController
    init() {
        self.dc = DataController()
    }
    
    func create(product: ProductDTO){
        let p = LocalProductDC(context: dc.container.viewContext)
        p.id =  Int64(product.id)
        p.title = product.title
        p.productDescription = product.description
        p.price = product.price
        p.discountPercentage = product.discountPercentage
        p.rating = product.rating
        p.tags = try? JSONEncoder().encode(product.tags)
        p.stock = Int64(product.stock)
        p.brand = product.brand
        p.category = product.category
        p.images = try? JSONEncoder().encode(product.images)
        p.thumbnail = product.thumbnail
        let reviews = product.reviews.map {
            ProductMapper.shared.toLocalReviewDC(
                dto: $0,
                context: dc.container.viewContext
            )
        }
        p.reviews = NSSet(array: reviews)
        p.dimensions = ProductMapper.shared.toLocalProductDimentionDC(
            dto: product.dimensions,
            context: dc.container.viewContext
        )
        p.availability = product.availability
        p.sku = product.sku
        p.returnPolicy = product.returnPolicy
        p.shippingInformation = product.shippingInformation
        p.warrantyInformation = product.warrantyInformation
        p.weight = Int64(product.weight ?? 0) 
        do{
            try  dc.container.viewContext.save()
        }catch {
            
        }
    }
    
    
    
    func read(id: Int)throws -> Product{
        
        let request = NSFetchRequest<LocalProductDC>(entityName: "LocalProductDC")
        request.predicate = NSPredicate(format: "id == %d", id)
        do {
            guard let product = try dc.container.viewContext.fetch(request).first else {
                throw NetworkError.notFound
            }
            
            return ProductMapper.toDomain(product)
        }catch{
            throw NetworkError.notFound
        }
    }
    
    
    func getProducts(limit: Int, skip: Int) throws -> [Product] {
        let request = NSFetchRequest<LocalProductDC>(
            entityName: "LocalProductDC"
        )

        request.fetchLimit = limit
        request.fetchOffset = skip

        do {
            let entities = try dc.container.viewContext.fetch(request)

            return entities.map {
                ProductMapper.toDomain($0)
            }

        } catch {
            throw error
        }
    }
    
    func searchProducts(
        query: String,
        limit: Int,
        skip: Int
    ) throws -> [Product] {

        let request = NSFetchRequest<LocalProductDC>(
            entityName: "LocalProductDC"
        )

        let searchQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)

        request.predicate = NSPredicate(
            format: "title CONTAINS[cd] %@ OR productDescription CONTAINS[cd] %@ OR brand CONTAINS[cd] %@",
            searchQuery,
            searchQuery,
            searchQuery
        )

        request.fetchLimit = limit
        request.fetchOffset = skip

        request.sortDescriptors = [
            NSSortDescriptor(key: "id", ascending: true)
        ]

        do {
            let entities = try dc.container.viewContext.fetch(request)

            return entities.map {
                ProductMapper.toDomain($0)
            }

        } catch {
            throw error
        }
    }
    
    
    func update(id: Int,details: UpdateProductRequestDTO){
        
        let request = NSFetchRequest<LocalProductDC>(entityName: "LocalProductDC")
        request.predicate = NSPredicate(format: "id == %d", id)
        do {
            guard let product = try dc.container.viewContext.fetch(request).first else {
                print("Product not found")
                return
            }
            if let title = details.title {
                product.title = title
            }
            if let price = details.price {
                product.price = price
            }
            
            if let description = details.description
            {
                product.productDescription = description
            }
            
            
            if let cat = details.category {
                product.category = cat
            }
            if let thumbnail = details.thumbnail {
                product.thumbnail = thumbnail
            }
            
            try dc.container.viewContext.save()
            
        }catch {
            
        }
        
        
    }
    
    
    func delete(id: Int){
        let request = NSFetchRequest<LocalProductDC>(entityName: "LocalProductDC")
        request.predicate = NSPredicate(format: "id == %d", id)
        do {
            guard let product = try dc.container.viewContext.fetch(request).first else {
                print("Product not found")
                return
            }
            dc.container.viewContext.delete(product)
        } catch{
            
        }
        
        
    }
}

