public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refunds: Hashable, Sendable, JSON.Coded {
        public var refundAmount: PayPal.Money?
        public var transactions: [PayPal.RefundDetail]?

        public init(refundAmount: PayPal.Money? = nil, transactions: [PayPal.RefundDetail]? = nil) {
            self.refundAmount = refundAmount
            self.transactions = transactions
        }
    }
}
