import Foundation
import Combine

// MARK: ProductsViewModel
@MainActor
final class ProductsViewModel: ObservableObject {
    
    private let useCase: FetchProductsUseCaseProtocol
    @Published private(set) var viewState: ProductsViewState = .idle
    
    init(useCase: FetchProductsUseCaseProtocol) {
        self.useCase = useCase
    }
 
    func loadProducts() {
        viewState = .loading

         Task { [weak self] in
             guard let self = self else { return }

             let entities = await self.useCase.execute()

             let cellVMs = entities.map { ProductCellViewModel(from: $0) }
             
             if entities.isEmpty {
                self.viewState = .empty
                             return
                }

             self.viewState = .populated(cellVMs)
         }
     }


}
 


struct ProductCellViewModel: Identifiable, Equatable {
    let id: Int
    let title: String
    let subtitle: String
    let countText: String

    init(from entity: ProductEntity) {
        self.id = entity.id
        self.title = "\(entity.name) • \(entity.size)"
        self.subtitle = entity.color
        self.countText = "Qty: \(entity.count)"
    }
}

enum ProductsViewState: Equatable {
    case loading
    case populated([ProductCellViewModel])
    case idle
    case empty
}
