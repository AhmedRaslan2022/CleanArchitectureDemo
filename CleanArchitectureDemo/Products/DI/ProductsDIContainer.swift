//
//  ProductsDIContainer.swift
//  CleanArchitectureDemo
//
//  Created by AAIT on 22/11/2025.
//

final class ProductsDIContainer {

    
    private func makeFetchProductsRemoteDataSource() -> ProductsDataSourceProtocol {
        return RemoteProductsDataSource()
    }
    
    
    private func makeFetchProductsLocalDataSource() -> ProductsDataSourceProtocol {
        return LocalProductsDataSource()
    }
    
   
    
    private func makeFetchProductsRepository() -> ProductsRepositoryProtocol {
        return ProductsRepository(
            local: makeFetchProductsLocalDataSource(),
            remote: makeFetchProductsRemoteDataSource()
        )
    }
    
    
    private func makeFetchProductsUseCase() -> FetchProductsUseCaseProtocol {
        return FetchProductsUseCase(repo: makeFetchProductsRepository())
    }
    
    
    
    
    func makeProductsListView() -> ProductsListView {
        let vm = ProductsViewModel(useCase: makeFetchProductsUseCase())
        let view =  ProductsListView(vm: vm)
        return view
    }

   
}
