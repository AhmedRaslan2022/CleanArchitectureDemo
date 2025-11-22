import Foundation 

 
protocol ProductsRepositoryProtocol {
    func fetchProducts() async -> [ProductEntity]
}
