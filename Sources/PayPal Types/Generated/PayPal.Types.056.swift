public import JSON
public import JSON_Macros
public import PayPal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubsequentAction: Hashable, Sendable, JSON.Coded {
        public var links: [PayPal.VaultLinkDescription]?

        public init(links: [PayPal.VaultLinkDescription]? = nil) {
            self.links = links
        }
    }
}
