public import Pay_Pal_Types

extension PayPal.Path.V2.Customer {
    public struct PartnerReferral: Sendable {
        package let contract: PayPalContracts.API
        package let partnerReferralId: String
    }
}

extension PayPal.Path.V2.Customer {
    public func partnerReferral(_ partnerReferralId: String) -> PayPal.Path.V2.Customer.PartnerReferral { .init(contract: contract, partnerReferralId: partnerReferralId) }
}

extension PayPal.Path.V2.Customer.PartnerReferral {
    public func get() async throws(PayPal.Failure) -> PayPal.ReferralDataResponse { try await self.contract.v2.customer.partnerReferrals.get(partnerReferralId: self.partnerReferralId) }
}
