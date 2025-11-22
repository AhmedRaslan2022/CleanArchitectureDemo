//
//  DataSourceProtocol.swift
//  CleanArchitectureDemo
//
//  Created by AAIT on 22/11/2025.
//



protocol ProductsDataSourceProtocol {
    func fetchProducts() async -> [ProductDTO]
}
