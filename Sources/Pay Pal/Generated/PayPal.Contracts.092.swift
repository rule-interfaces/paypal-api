public import JSON
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Customer {
    public struct PartnerReferrals: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Customer {
    public var partnerReferrals: PayPal.Path.V2.Customer.PartnerReferrals { .init(contract: contract) }
}

extension PayPal.Path.V2.Customer.PartnerReferrals {
    public func create(
        operations: [PayPal.Operation],
        legalConsents: [PayPal.LegalConsent],
        individualOwners: [PayPal.IndividualOwner]? = nil,
        businessEntity: PayPal.BusinessEntity? = nil,
        email: String? = nil,
        preferredLanguageCode: String? = nil,
        trackingId: String? = nil,
        partnerConfigOverride: PayPal.PartnerConfigOverride? = nil,
        financialInstruments: PayPal.FinancialInstruments? = nil,
        products: [String]? = nil,
        capabilities: [PayPalContracts.API.V2.Customer.PartnerReferrals.Request.Create.Capabilities]? = nil,
        outsideProcessDependencies: [JSON]? = nil,
        payoutAttributes: PayPal.PayoutAttributes? = nil,
        legalCountryCode: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.CreateReferralDataResponse {
        try await self.contract.v2.customer.partnerReferrals.create(
            PayPalContracts.API.V2.Customer.PartnerReferrals.Request.Create(
                operations: operations,
                legalConsents: legalConsents,
                individualOwners: individualOwners,
                businessEntity: businessEntity,
                email: email,
                preferredLanguageCode: preferredLanguageCode,
                trackingId: trackingId,
                partnerConfigOverride: partnerConfigOverride,
                financialInstruments: financialInstruments,
                products: products,
                capabilities: capabilities,
                outsideProcessDependencies: outsideProcessDependencies,
                payoutAttributes: payoutAttributes,
                legalCountryCode: legalCountryCode
            )
        )
    }
}
