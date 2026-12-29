public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutBatch: Hashable, Sendable, JSON.Coded {
        public var totalItems: Int64?
        public var totalPages: Int64?
        public var batchHeader: PayPal.PayoutBatchHeader?
        public var items: [PayPal.PayoutBatchItems]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            totalItems: Int64? = nil,
            totalPages: Int64? = nil,
            batchHeader: PayPal.PayoutBatchHeader? = nil,
            items: [PayPal.PayoutBatchItems]? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.totalItems = totalItems
            self.totalPages = totalPages
            self.batchHeader = batchHeader
            self.items = items
            self.links = links
        }
    }
}
