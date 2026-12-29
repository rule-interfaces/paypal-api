public import Pay_Pal_Types

extension PayPal.Path.V1.Payments {
    public struct PayoutItem: Sendable {
        package let contract: PayPalContracts.API
        package let payoutItemId: String
    }
}

extension PayPal.Path.V1.Payments {
    public func payoutItem(_ payoutItemId: String) -> PayPal.Path.V1.Payments.PayoutItem { .init(contract: contract, payoutItemId: payoutItemId) }
}

extension PayPal.Path.V1.Payments.PayoutItem {
    public func get() async throws(PayPal.Failure) -> PayPal.PayoutItem { try await self.contract.v1.payments.payoutsItem.get(payoutItemId: self.payoutItemId) }

    public func cancel() async throws(PayPal.Failure) -> PayPal.PayoutItem { try await self.contract.v1.payments.payoutsItem.cancel(payoutItemId: self.payoutItemId) }
}
