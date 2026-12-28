public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutOption: Hashable, Sendable, JSON.Coded {
        public var checkoutOptionName: String?
        public var checkoutOptionValue: String?

        public init(checkoutOptionName: String? = nil, checkoutOptionValue: String? = nil) {
            self.checkoutOptionName = checkoutOptionName
            self.checkoutOptionValue = checkoutOptionValue
        }
    }
}
