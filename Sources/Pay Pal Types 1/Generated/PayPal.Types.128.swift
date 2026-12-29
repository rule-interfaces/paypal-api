public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDetails: Hashable, Sendable, JSON.Coded {
        public var allowedRefundAmount: PayPal.Money?

        public init(allowedRefundAmount: PayPal.Money? = nil) {
            self.allowedRefundAmount = allowedRefundAmount
        }
    }
}
