public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountSummaryDetail: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String?
        public var value: String?
        public var breakdown: PayPal.InvoicingAmountWithBreakdown?

        public init(currencyCode: String? = nil, value: String? = nil, breakdown: PayPal.InvoicingAmountWithBreakdown? = nil) {
            self.currencyCode = currencyCode
            self.value = value
            self.breakdown = breakdown
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payments: Hashable, Sendable, JSON.Coded {
        public var paidAmount: PayPal.Money?
        public var transactions: [PayPal.PaymentDetail]?

        public init(paidAmount: PayPal.Money? = nil, transactions: [PayPal.PaymentDetail]? = nil) {
            self.paidAmount = paidAmount
            self.transactions = transactions
        }
    }
}
