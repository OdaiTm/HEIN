//
//  DI.swift
//  HEIN
//
//  Created by Odai Tmrawe on 25/11/2026.
//

import Foundation
import Combine
class Di: ObservableObject {
    private  let apiService: APIService
    private  let dataController: DataController
    private  let productRepository: ProductRepository
    private  let categoryRepository: CategoryRepository
    let productUseCase: ProductUseCase
    let categoryUseCase: CategoryUseCase 
    private  let uApiServiice: UserAPIServices
    private let userRepository: UserRepository
    let userUseCase: UserUseCase
    var user: User
    init() {
        self.apiService = APIService()
        self.dataController = DataController()
        self.productRepository = ProductRepository(apiService: apiService, dataController: dataController)
        self.categoryRepository = CategoryRepository(apiService: apiService, dataController: dataController)
        self.productUseCase = ProductUseCase(repository: productRepository)
        self.categoryUseCase = CategoryUseCase(repository: categoryRepository)
        uApiServiice = UserAPIServices()
        userRepository = UserRepository(apiServics: uApiServiice)
        userUseCase = UserUseCase(userRepository: userRepository)
        user = User(id: 1, username: "", email: "", firstName: "", gender: "", image: "", accessToken: "", refreshToken: "")
    }
    
}
