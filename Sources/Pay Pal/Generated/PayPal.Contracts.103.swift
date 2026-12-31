public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Pay_Pal_Types
public import Pay_Pal_Types_1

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
        planId: String,
        startTime: String? = nil,
        quantity: String? = nil,
        shippingAmount: PayPal.Money? = nil,
        subscriber: PayPal.SubscriberRequest? = nil,
        autoRenewal: Bool? = nil,
        applicationContext: PayPal.ApplicationContext? = nil,
        customId: String? = nil,
        plan: PayPal.PlanOverride? = nil,
        merchantInventory: JSON? = nil,
        prefer: String? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.Subscription {
        try await self.contract.v1.billing.subscriptions.create(
            PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders(prefer: prefer, payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Billing.Subscriptions.Request.Create(
                planId: planId,
                startTime: startTime,
                quantity: quantity,
                shippingAmount: shippingAmount,
                subscriber: subscriber,
                autoRenewal: autoRenewal,
                applicationContext: applicationContext,
                customId: customId,
                plan: plan,
                merchantInventory: merchantInventory
            )
        ).body
    }

    public func createReply(
        planId: String,
        startTime: String? = nil,
        quantity: String? = nil,
        shippingAmount: PayPal.Money? = nil,
        subscriber: PayPal.SubscriberRequest? = nil,
        autoRenewal: Bool? = nil,
        applicationContext: PayPal.ApplicationContext? = nil,
        customId: String? = nil,
        plan: PayPal.PlanOverride? = nil,
        merchantInventory: JSON? = nil,
        prefer: String? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Subscription> {
        try await self.contract.v1.billing.subscriptions.create(
            PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders(prefer: prefer, payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Billing.Subscriptions.Request.Create(
                planId: planId,
                startTime: startTime,
                quantity: quantity,
                shippingAmount: shippingAmount,
                subscriber: subscriber,
                autoRenewal: autoRenewal,
                applicationContext: applicationContext,
                customId: customId,
                plan: plan,
                merchantInventory: merchantInventory
            )
        )
    }
}
