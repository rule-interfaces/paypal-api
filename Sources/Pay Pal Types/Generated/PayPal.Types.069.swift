public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksLookup: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var clientId: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(id: String? = nil, clientId: String? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.id = id
            self.clientId = clientId
            self.links = links
        }
    }
}
