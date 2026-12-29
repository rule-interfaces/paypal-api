public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

extension PayPal.Path.V1.Billing {
    public struct Subscriptions: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Billing {
    public var subscriptions: PayPal.Path.V1.Billing.Subscriptions { .init(contract: contract) }
}

extension PayPal.Path.V1.Billing.Subscriptions {
    public func create(
        _ headers: PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.Subscription {
        try await self.contract.v1.billing.subscriptions.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Subscription> {
        try await self.contract.v1.billing.subscriptions.create(headers, request)
    }
}
