public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payout: Hashable, Sendable, JSON.Coded {
        public var batchHeader: PayPal.PayoutHeader?
        public var links: [PayPal.VaultLinkDescription]?

        public init(batchHeader: PayPal.PayoutHeader? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.batchHeader = batchHeader
            self.links = links
        }
    }
}
