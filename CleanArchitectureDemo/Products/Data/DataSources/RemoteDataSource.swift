//
//  RemoteDataSource.swift
//  CleanArchitectureDemo
//
//  Created by AAIT on 22/11/2025.
//

final class RemoteProductsDataSource: ProductsDataSourceProtocol {
 
    
    func fetchProducts() async -> [ProductDTO] {

        return [
            ProductDTO(id: 1, name: "T-Shirt", size: "L", color: "Black", count: 10),
            ProductDTO(id: 2, name: "Shoes", size: "42", color: "White", count: 5),
        ]
    }
}
