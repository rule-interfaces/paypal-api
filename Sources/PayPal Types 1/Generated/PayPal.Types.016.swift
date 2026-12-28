public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentReference: Hashable, Sendable, JSON.Coded {
        public var paymentId: String?

        public init(paymentId: String? = nil) {
            self.paymentId = paymentId
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundReference: Hashable, Sendable, JSON.Coded {
        public var refundId: String?

        public init(refundId: String? = nil) {
            self.refundId = refundId
        }
    }
}
