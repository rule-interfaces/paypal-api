public import Pay_Pal_Types

extension PayPal.Path.V1.Payments {
    public struct Payouts: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Payments {
    public var payouts: PayPal.Path.V1.Payments.Payouts { .init(contract: contract) }
}

extension PayPal.Path.V1.Payments.Payouts {
    public func create(
        _ headers: PayPalContracts.API.V1.Payments.Payouts.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.Payments.Payouts.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.Payout {
        try await self.contract.v1.payments.payouts.create(headers, request)
    }
}
