public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Checkout {
    public struct Order: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V2.Checkout {
    public func order(_ id: String) -> PayPal.Path.V2.Checkout.Order { .init(contract: contract, id: id) }
}

extension PayPal.Path.V2.Checkout.Order {
    public func get(
        _ query: PayPalContracts.API.V2.Checkout.Orders.Request.GetQuery,
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.GetHeaders
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.get(id: self.id, query, headers)
    }

    public func update(_ headers: PayPalContracts.API.V2.Checkout.Orders.Request.UpdateHeaders, _ request: [PayPal.Patch]) async throws(PayPal.Failure) {
        try await self.contract.v2.checkout.orders.update(id: self.id, headers, request)
    }

    public func confirmPaymentSource(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSourceHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSource
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.confirmPaymentSource(id: self.id, headers, request)
    }

    public func authorize(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Authorize
    ) async throws(PayPal.Failure) -> PayPal.OrderAuthorizeResponse {
        try await self.contract.v2.checkout.orders.authorize(id: self.id, headers, request).body
    }

    public func capture(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Capture
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.capture(id: self.id, headers, request).body
    }

    public func track(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Track
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.track(id: self.id, headers, request).body
    }

    public func authorizeReply(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Authorize
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.OrderAuthorizeResponse> {
        try await self.contract.v2.checkout.orders.authorize(id: self.id, headers, request)
    }

    public func captureReply(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Capture
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order> {
        try await self.contract.v2.checkout.orders.capture(id: self.id, headers, request)
    }

    public func trackReply(
        _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders,
        _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Track
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order> {
        try await self.contract.v2.checkout.orders.track(id: self.id, headers, request)
    }
}
