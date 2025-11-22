import Foundation 

 
protocol FetchProductsUseCaseProtocol {
    func execute() async -> [ProductEntity]
}

final class FetchProductsUseCase: FetchProductsUseCaseProtocol {

    private let repo: ProductsRepositoryProtocol

    init(repo: ProductsRepositoryProtocol) {
        self.repo = repo
    }

    func execute() async -> [ProductEntity] {
        await repo.fetchProducts()
    }
}
