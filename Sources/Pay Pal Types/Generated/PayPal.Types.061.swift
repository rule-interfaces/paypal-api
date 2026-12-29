public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResponse: Hashable, Sendable, JSON.Coded {
        public var transactionDetails: [PayPal.TransactionDetail]?
        public var accountNumber: String?
        public var startDate: String?
        public var endDate: String?
        public var lastRefreshedDatetime: String?
        public var page: Int64?
        public var totalItems: Int64?
        public var totalPages: Int64?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            transactionDetails: [PayPal.TransactionDetail]? = nil,
            accountNumber: String? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            lastRefreshedDatetime: String? = nil,
            page: Int64? = nil,
            totalItems: Int64? = nil,
            totalPages: Int64? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.transactionDetails = transactionDetails
            self.accountNumber = accountNumber
            self.startDate = startDate
            self.endDate = endDate
            self.lastRefreshedDatetime = lastRefreshedDatetime
            self.page = page
            self.totalItems = totalItems
            self.totalPages = totalPages
            self.links = links
        }
    }
}
