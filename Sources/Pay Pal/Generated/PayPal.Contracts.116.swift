public import Pay_Pal_Types

extension PayPal.Path.V1.Payments {
    public struct Payout: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.Payments {
    public func payout(_ id: String) -> PayPal.Path.V1.Payments.Payout { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.Payments.Payout {
    public func get(fields: String? = nil, page: Int64? = nil, pageSize: Int64? = nil, totalRequired: Bool? = nil) async throws(PayPal.Failure) -> PayPal.PayoutBatch {
        try await self.contract.v1.payments.payouts.get(
            id: self.id,
            PayPalContracts.API.V1.Payments.Payouts.Request.GetQuery(fields: fields, page: page, pageSize: pageSize, totalRequired: totalRequired)
        )
    }
}
