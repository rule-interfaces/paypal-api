public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Billing {
    public struct Plans: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Billing {
    public var plans: PayPal.Path.V1.Billing.Plans { .init(contract: contract) }
}

extension PayPal.Path.V1.Billing.Plans {
    public func list(productId: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, totalRequired: Bool? = nil, prefer: String? = nil) async throws(PayPal.Failure) -> PayPal.PlanCollection {
        try await self.contract.v1.billing.plans.list(
            PayPalContracts.API.V1.Billing.Plans.Request.ListQuery(productId: productId, pageSize: pageSize, page: page, totalRequired: totalRequired),
            PayPalContracts.API.V1.Billing.Plans.Request.ListHeaders(prefer: prefer)
        )
    }

    public func create(
        productId: String,
        name: String,
        billingCycles: [PayPal.SubscriptionBillingCycle],
        paymentPreferences: PayPal.PaymentPreferences,
        status: PayPalContracts.API.V1.Billing.Plans.Request.Create.Status? = nil,
        description: String? = nil,
        taxes: PayPal.Taxes? = nil,
        quantitySupported: Bool? = nil,
        prefer: String? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.SubscriptionPlan {
        try await self.contract.v1.billing.plans.create(
            PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders(prefer: prefer, payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Billing.Plans.Request.Create(
                productId: productId,
                name: name,
                billingCycles: billingCycles,
                paymentPreferences: paymentPreferences,
                status: status,
                description: description,
                taxes: taxes,
                quantitySupported: quantitySupported
            )
        ).body
    }

    public func createReply(
        productId: String,
        name: String,
        billingCycles: [PayPal.SubscriptionBillingCycle],
        paymentPreferences: PayPal.PaymentPreferences,
        status: PayPalContracts.API.V1.Billing.Plans.Request.Create.Status? = nil,
        description: String? = nil,
        taxes: PayPal.Taxes? = nil,
        quantitySupported: Bool? = nil,
        prefer: String? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubscriptionPlan> {
        try await self.contract.v1.billing.plans.create(
            PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders(prefer: prefer, payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Billing.Plans.Request.Create(
                productId: productId,
                name: name,
                billingCycles: billingCycles,
                paymentPreferences: paymentPreferences,
                status: status,
                description: description,
                taxes: taxes,
                quantitySupported: quantitySupported
            )
        )
    }
}
