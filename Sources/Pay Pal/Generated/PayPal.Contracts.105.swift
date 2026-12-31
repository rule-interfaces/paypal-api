public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Billing {
    public struct Subscription: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.Billing {
    public func subscription(_ id: String) -> PayPal.Path.V1.Billing.Subscription { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.Billing.Subscription {
    public func get(fields: String? = nil) async throws(PayPal.Failure) -> PayPal.Subscription {
        try await self.contract.v1.billing.subscriptions.get(id: self.id, PayPalContracts.API.V1.Billing.Subscriptions.Request.GetQuery(fields: fields))
    }

    public func update(_ request: [PayPal.Patch]) async throws(PayPal.Failure) { try await self.contract.v1.billing.subscriptions.update(id: self.id, request) }

    public func revise(
        planId: String? = nil,
        quantity: String? = nil,
        shippingAmount: PayPal.Money? = nil,
        shippingAddress: PayPal.SubscriptionShippingDetail? = nil,
        applicationContext: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext? = nil,
        plan: PayPal.PlanOverride? = nil
    ) async throws(PayPal.Failure) -> PayPal.SubscriptionReviseResponse {
        try await self.contract.v1.billing.subscriptions.revise(
            id: self.id,
            PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise(
                planId: planId,
                quantity: quantity,
                shippingAmount: shippingAmount,
                shippingAddress: shippingAddress,
                applicationContext: applicationContext,
                plan: plan
            )
        )
    }

    public func suspend(reason: String) async throws(PayPal.Failure) {
        try await self.contract.v1.billing.subscriptions.suspend(id: self.id, PayPalContracts.API.V1.Billing.Subscriptions.Request.Suspend(reason: reason))
    }

    public func cancel(reason: String) async throws(PayPal.Failure) {
        try await self.contract.v1.billing.subscriptions.cancel(id: self.id, PayPalContracts.API.V1.Billing.Subscriptions.Request.Cancel(reason: reason))
    }

    public func activate(reason: String? = nil) async throws(PayPal.Failure) {
        try await self.contract.v1.billing.subscriptions.activate(id: self.id, PayPalContracts.API.V1.Billing.Subscriptions.Request.Activate(reason: reason))
    }

    public func capture(note: String, amount: PayPal.Money, payPalRequestId: String? = nil) async throws(PayPal.Failure) -> PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply {
        try await self.contract.v1.billing.subscriptions.capture(
            id: self.id,
            PayPalContracts.API.V1.Billing.Subscriptions.Request.CaptureHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture(note: note, amount: amount)
        ).body
    }

    public func captureReply(
        note: String,
        amount: PayPal.Money,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply> {
        try await self.contract.v1.billing.subscriptions.capture(
            id: self.id,
            PayPalContracts.API.V1.Billing.Subscriptions.Request.CaptureHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture(note: note, amount: amount)
        )
    }
}
