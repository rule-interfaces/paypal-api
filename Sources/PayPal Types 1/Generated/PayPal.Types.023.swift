public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReferralDataResponse: Hashable, Sendable, JSON.Coded {
        public var links: [PayPal.VaultLinkDescription]?

        public init(links: [PayPal.VaultLinkDescription]? = nil) {
            self.links = links
        }
    }
}
