public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeError: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var message: String
        public var debugId: String
        public var informationLink: String?
        public var details: [PayPal.DisputeErrorDetail]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(name: String, message: String, debugId: String, informationLink: String? = nil, details: [PayPal.DisputeErrorDetail]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.name = name
            self.message = message
            self.debugId = debugId
            self.informationLink = informationLink
            self.details = details
            self.links = links
        }
    }
}
