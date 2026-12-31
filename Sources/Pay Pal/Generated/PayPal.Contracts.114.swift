public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Payments {
    public struct Payouts: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Payments {
    public var payouts: PayPal.Path.V1.Payments.Payouts { .init(contract: contract) }
}

extension PayPal.Path.V1.Payments.Payouts {
    public func create(senderBatchHeader: PayPal.SenderBatchHeader, items: [PayPal.PayoutItemRequest], payPalRequestId: String? = nil) async throws(PayPal.Failure) -> PayPal.Payout {
        try await self.contract.v1.payments.payouts.create(
            PayPalContracts.API.V1.Payments.Payouts.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.Payments.Payouts.Request.Create(senderBatchHeader: senderBatchHeader, items: items)
        )
    }
}
