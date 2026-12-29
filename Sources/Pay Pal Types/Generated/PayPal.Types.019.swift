public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoices: Hashable, Sendable, JSON.Coded {
        public var totalPages: Int64?
        public var totalItems: Int64?
        public var items: [PayPal.Invoice]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(totalPages: Int64? = nil, totalItems: Int64? = nil, items: [PayPal.Invoice]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.totalPages = totalPages
            self.totalItems = totalItems
            self.items = items
            self.links = links
        }
    }
}
