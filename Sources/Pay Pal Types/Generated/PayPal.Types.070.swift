public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventList: Hashable, Sendable, JSON.Coded {
        public var events: [PayPal.Event]?
        public var count: Int64?
        public var links: [PayPal.VaultLinkDescription]?

        public init(events: [PayPal.Event]? = nil, count: Int64? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.events = events
            self.count = count
            self.links = links
        }
    }
}
