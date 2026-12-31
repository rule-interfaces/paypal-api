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
        intent: PayPalContracts.API.V2.Checkout.Orders.Request.Create.Intent,
        purchaseUnits: [PayPal.PurchaseUnitRequest],
        payer: PayPal.Payer? = nil,
        paymentSource: PayPal.Indirect<PayPal.PaymentSource>? = nil,
        applicationContext: PayPal.OrderApplicationContext? = nil,
        payPalRequestId: String? = nil,
        payPalPartnerAttributionId: String? = nil,
        payPalClientMetadataId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.create(
            PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders(
                payPalRequestId: payPalRequestId,
                payPalPartnerAttributionId: payPalPartnerAttributionId,
                payPalClientMetadataId: payPalClientMetadataId,
                prefer: prefer,
                payPalAuthAssertion: payPalAuthAssertion
            ),
            PayPalContracts.API.V2.Checkout.Orders.Request.Create(intent: intent, purchaseUnits: purchaseUnits, payer: payer, paymentSource: paymentSource, applicationContext: applicationContext)
        ).body
    }

    public func createReply(
        intent: PayPalContracts.API.V2.Checkout.Orders.Request.Create.Intent,
        purchaseUnits: [PayPal.PurchaseUnitRequest],
        payer: PayPal.Payer? = nil,
        paymentSource: PayPal.Indirect<PayPal.PaymentSource>? = nil,
        applicationContext: PayPal.OrderApplicationContext? = nil,
        payPalRequestId: String? = nil,
        payPalPartnerAttributionId: String? = nil,
        payPalClientMetadataId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order> {
        try await self.contract.v2.checkout.orders.create(
            PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders(
                payPalRequestId: payPalRequestId,
                payPalPartnerAttributionId: payPalPartnerAttributionId,
                payPalClientMetadataId: payPalClientMetadataId,
                prefer: prefer,
                payPalAuthAssertion: payPalAuthAssertion
            ),
            PayPalContracts.API.V2.Checkout.Orders.Request.Create(intent: intent, purchaseUnits: purchaseUnits, payer: payer, paymentSource: paymentSource, applicationContext: applicationContext)
        )
    }
}
