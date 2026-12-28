public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceNumber: Hashable, Sendable, JSON.Coded {
        public var invoiceNumber: String?
        public var invoiceId: String?

        public init(invoiceNumber: String? = nil, invoiceId: String? = nil) {
            self.invoiceNumber = invoiceNumber
            self.invoiceId = invoiceId
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountRange: Hashable, Sendable, JSON.Coded {
        public var lowerAmount: PayPal.Money
        public var upperAmount: PayPal.Money

        public init(lowerAmount: PayPal.Money, upperAmount: PayPal.Money) {
            self.lowerAmount = lowerAmount
            self.upperAmount = upperAmount
        }
    }
}
