public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackerIdentifierCollection: Hashable, Sendable, JSON.Coded {
        public var trackerIdentifiers: [PayPal.TrackerIdentifier]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(trackerIdentifiers: [PayPal.TrackerIdentifier]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.trackerIdentifiers = trackerIdentifiers
            self.links = links
        }
    }
}
