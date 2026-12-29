public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Catalogs {
    public struct Products: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Catalogs {
    public var products: PayPal.Path.V1.Catalogs.Products { .init(contract: contract) }
}

extension PayPal.Path.V1.Catalogs.Products {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, totalRequired: Bool? = nil) async throws(PayPal.Failure) -> PayPal.ProductCollection {
        try await self.contract.v1.catalogs.products.list(PayPalContracts.API.V1.Catalogs.Products.Request.ListQuery(pageSize: pageSize, page: page, totalRequired: totalRequired))
    }

    public func create(
        _ headers: PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Catalogs.Products.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.Product {
        try await self.contract.v1.catalogs.products.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Catalogs.Products.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Product> {
        try await self.contract.v1.catalogs.products.create(headers, request)
    }
}
