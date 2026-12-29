public import Pay_Pal_Types

extension PayPal.Path.V2.Payments {
    public struct FindEligibleMethods: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Payments {
    public var findEligibleMethods: PayPal.Path.V2.Payments.FindEligibleMethods { .init(contract: contract) }
}

extension PayPal.Path.V2.Payments.FindEligibleMethods {
    public func find(
        _ headers: PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.FindHeaders,
        _ request: PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.Find
    ) async throws(PayPal.Failure) -> PayPal.FindEligibleMethodsResponse {
        try await self.contract.v2.payments.findEligibleMethods.find(headers, request)
    }
}
