public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

extension PayPal.Path.V2.Checkout {
    public struct Orders: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Checkout {
    public var orders: PayPal.Path.V2.Checkout.Orders { .init(contract: contract) }
}

extension PayPal.Path.V2.Checkout.Orders {
    public func create(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order> {
        try await self.contract.v2.checkout.orders.create(headers, request)
    }
}
