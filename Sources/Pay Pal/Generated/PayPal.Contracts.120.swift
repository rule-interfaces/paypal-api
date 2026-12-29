public import Pay_Pal_Types

extension PayPal.Path.V1.Reporting {
    public struct Balances: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Reporting {
    public var balances: PayPal.Path.V1.Reporting.Balances { .init(contract: contract) }
}

extension PayPal.Path.V1.Reporting.Balances {
    public func get(asOfTime: String? = nil, currencyCode: String? = nil) async throws(PayPal.Failure) -> PayPal.BalancesResponse {
        try await self.contract.v1.reporting.balances.get(PayPalContracts.API.V1.Reporting.Balances.Request.GetQuery(asOfTime: asOfTime, currencyCode: currencyCode))
    }
}
