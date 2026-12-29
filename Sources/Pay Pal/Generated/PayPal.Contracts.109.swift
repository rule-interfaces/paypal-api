public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Catalogs {
    public struct Product: Sendable {
        package let contract: PayPalContracts.API
        package let productId: String
    }
}

extension PayPal.Path.V1.Catalogs {
    public func product(_ productId: String) -> PayPal.Path.V1.Catalogs.Product { .init(contract: contract, productId: productId) }
}

extension PayPal.Path.V1.Catalogs.Product {
    public func get() async throws(PayPal.Failure) -> PayPal.Product { try await self.contract.v1.catalogs.products.get(productId: self.productId) }

    public func update(_ request: [PayPal.Patch]) async throws(PayPal.Failure) { try await self.contract.v1.catalogs.products.update(productId: self.productId, request) }
}
