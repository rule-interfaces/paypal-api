public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCollectionElement: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var createTime: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(id: String? = nil, name: String? = nil, description: String? = nil, createTime: String? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.id = id
            self.name = name
            self.description = description
            self.createTime = createTime
            self.links = links
        }
    }
}
