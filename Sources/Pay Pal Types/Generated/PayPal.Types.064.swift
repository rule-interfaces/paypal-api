public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchTrackerCollection: Hashable, Sendable, JSON.Coded {
        public var trackerIdentifiers: [PayPal.TrackerIdentifier]?
        public var errors: [PayPal.TrackingError]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(trackerIdentifiers: [PayPal.TrackerIdentifier]? = nil, errors: [PayPal.TrackingError]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.trackerIdentifiers = trackerIdentifiers
            self.errors = errors
            self.links = links
        }
    }
}
