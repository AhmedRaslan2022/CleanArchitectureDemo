//
//  ProductMapper.swift
//  CleanArchitectureDemo
//
//  Created by AAIT on 22/11/2025.
//

extension ProductDTO {
    func mapToEntity()-> ProductEntity{
        return ProductEntity(id: self.id, name: self.name, size: self.size, color: self.color, count: self.count)
    }
}
