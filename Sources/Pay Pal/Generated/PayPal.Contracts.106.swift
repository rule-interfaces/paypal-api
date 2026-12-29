public import Pay_Pal_Types

extension PayPal.Path.V1.Billing.Subscription {
    public struct Transactions: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.Billing.Subscription {
    public var transactions: PayPal.Path.V1.Billing.Subscription.Transactions { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.Billing.Subscription.Transactions {
    public func list(startTime: String, endTime: String) async throws(PayPal.Failure) -> PayPal.TransactionsList {
        try await self.contract.v1.billing.subscriptions.transactions.list(
            id: self.id,
            PayPalContracts.API.V1.Billing.Subscriptions.Transactions.Request.ListQuery(startTime: startTime, endTime: endTime)
        )
    }
}
