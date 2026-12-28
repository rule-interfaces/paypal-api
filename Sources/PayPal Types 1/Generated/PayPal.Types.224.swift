public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDetailTaxAmount: Hashable, Sendable, JSON.Coded {
        public var taxAmount: PayPal.Money?

        public init(taxAmount: PayPal.Money? = nil) {
            self.taxAmount = taxAmount
        }
    }
}
