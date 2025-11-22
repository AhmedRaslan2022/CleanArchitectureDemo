 import Foundation

final class ProductsRepository: ProductsRepositoryProtocol {

    private let local: ProductsDataSourceProtocol
    private let remote: ProductsDataSourceProtocol

    init(local: ProductsDataSourceProtocol,
         remote: ProductsDataSourceProtocol) {
        self.local = local
        self.remote = remote
    }

    func fetchProducts() async -> [ProductEntity] {

        let localProducts = await local.fetchProducts().map({
            $0.mapToEntity()
        })

        if !localProducts.isEmpty {
            return localProducts
        }

        let remoteProducts = await remote.fetchProducts().map({
            $0.mapToEntity()
        })
        return remoteProducts
    }
}
