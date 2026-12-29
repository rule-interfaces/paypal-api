public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralDataResponse: Hashable, Sendable, JSON.Coded {
        public var partnerReferralId: String?
        public var submitterPayerId: String?
        public var submitterClientId: String?
        public var referralData: PayPal.ReferralData?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            partnerReferralId: String? = nil,
            submitterPayerId: String? = nil,
            submitterClientId: String? = nil,
            referralData: PayPal.ReferralData? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.partnerReferralId = partnerReferralId
            self.submitterPayerId = submitterPayerId
            self.submitterClientId = submitterClientId
            self.referralData = referralData
            self.links = links
        }
    }
}
