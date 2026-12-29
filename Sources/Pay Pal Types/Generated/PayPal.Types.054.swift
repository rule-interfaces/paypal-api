public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeSearch: Hashable, Sendable, JSON.Coded {
        public var items: [PayPal.DisputeInfo]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(items: [PayPal.DisputeInfo]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.items = items
            self.links = links
        }
    }
}
