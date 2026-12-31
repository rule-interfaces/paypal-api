public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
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
        name: String,
        type: PayPalContracts.API.V1.Catalogs.Products.Request.Create.TypeValue,
        id: String? = nil,
        description: String? = nil,
        category: PayPalContracts.API.V1.Catalogs.Products.Request.Create.Category? = nil,
        imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        homeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        prefer: String? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.Product {
        try await self.contract.v1.catalogs.products.create(
            PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders(prefer: prefer, payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Catalogs.Products.Request.Create(name: name, type: type, id: id, description: description, category: category, imageUrl: imageUrl, homeUrl: homeUrl)
        ).body
    }

    public func createReply(
        name: String,
        type: PayPalContracts.API.V1.Catalogs.Products.Request.Create.TypeValue,
        id: String? = nil,
        description: String? = nil,
        category: PayPalContracts.API.V1.Catalogs.Products.Request.Create.Category? = nil,
        imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        homeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        prefer: String? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Product> {
        try await self.contract.v1.catalogs.products.create(
            PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders(prefer: prefer, payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Catalogs.Products.Request.Create(name: name, type: type, id: id, description: description, category: category, imageUrl: imageUrl, homeUrl: homeUrl)
        )
    }
}
