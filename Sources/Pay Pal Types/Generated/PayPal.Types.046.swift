public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionsList: Hashable, Sendable, JSON.Coded {
        public var transactions: [PayPal.Transaction]?
        public var totalItems: Int64?
        public var totalPages: Int64?
        public var links: [PayPal.VaultLinkDescription]?

        public init(transactions: [PayPal.Transaction]? = nil, totalItems: Int64? = nil, totalPages: Int64? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.transactions = transactions
            self.totalItems = totalItems
            self.totalPages = totalPages
            self.links = links
        }
    }
}
