public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackerIdentifier: Hashable, Sendable, JSON.Coded {
        public var transactionId: String
        public var trackingNumber: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(transactionId: String, trackingNumber: String? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.transactionId = transactionId
            self.trackingNumber = trackingNumber
            self.links = links
        }
    }
}
