public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

extension PayPal.Path.V1.Billing {
    public struct Plans: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Billing {
    public var plans: PayPal.Path.V1.Billing.Plans { .init(contract: contract) }
}

extension PayPal.Path.V1.Billing.Plans {
    public func list(
        _ query: PayPalContracts.API.V1.Billing.Plans.Request.ListQuery,
        _ headers: PayPalContracts.API.V1.Billing.Plans.Request.ListHeaders
    ) async throws(PayPal.Failure) -> PayPal.PlanCollection {
        try await self.contract.v1.billing.plans.list(query, headers)
    }

    public func create(
        _ headers: PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Billing.Plans.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.SubscriptionPlan {
        try await self.contract.v1.billing.plans.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Billing.Plans.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubscriptionPlan> {
        try await self.contract.v1.billing.plans.create(headers, request)
    }
}
