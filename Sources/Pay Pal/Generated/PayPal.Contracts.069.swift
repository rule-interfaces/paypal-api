public import Pay_Pal_Types
public import Pay_Pal_Types_1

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
        customer: PayPal.FindEligibleMethodsRequestCustomer? = nil,
        purchaseUnits: [PayPal.EligibilityPurchaseUnitRequest]? = nil,
        preferences: PayPal.FindEligibleMethodsRequestPreferences? = nil,
        payPalAuthAssertion: String? = nil,
        userAgent: String? = nil,
        payPalClientMetadataId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.FindEligibleMethodsResponse {
        try await self.contract.v2.payments.findEligibleMethods.find(
            PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.FindHeaders(payPalAuthAssertion: payPalAuthAssertion, userAgent: userAgent, payPalClientMetadataId: payPalClientMetadataId),
            PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.Find(customer: customer, purchaseUnits: purchaseUnits, preferences: preferences)
        )
    }
}
