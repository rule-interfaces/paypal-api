public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Level2CardProcessingData: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String?
        public var taxTotal: PayPal.Money?

        public init(invoiceId: String? = nil, taxTotal: PayPal.Money? = nil) {
            self.invoiceId = invoiceId
            self.taxTotal = taxTotal
        }
    }
}
