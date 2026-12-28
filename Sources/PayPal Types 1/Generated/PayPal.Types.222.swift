public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgreedRefundDetails: Hashable, Sendable, JSON.Coded {
        public var merchantAgreedRefund: Bool?
        public var merchantAgreedRefundTime: String?

        public init(merchantAgreedRefund: Bool? = nil, merchantAgreedRefundTime: String? = nil) {
            self.merchantAgreedRefund = merchantAgreedRefund
            self.merchantAgreedRefundTime = merchantAgreedRefundTime
        }
    }
}
