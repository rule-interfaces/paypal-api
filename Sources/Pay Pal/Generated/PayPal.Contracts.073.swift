public import Pay_Pal_Types

extension PayPal.Path.V2.Payments {
    public struct Refund: Sendable {
        package let contract: PayPalContracts.API
        package let refundId: String
    }
}

extension PayPal.Path.V2.Payments {
    public func refund(_ refundId: String) -> PayPal.Path.V2.Payments.Refund { .init(contract: contract, refundId: refundId) }
}

extension PayPal.Path.V2.Payments.Refund {
    public func get(payPalAuthAssertion: String? = nil) async throws(PayPal.Failure) -> PayPal.PaymentsRefund {
        try await self.contract.v2.payments.refunds.get(refundId: self.refundId, PayPalContracts.API.V2.Payments.Refunds.Request.GetHeaders(payPalAuthAssertion: payPalAuthAssertion))
    }
}
