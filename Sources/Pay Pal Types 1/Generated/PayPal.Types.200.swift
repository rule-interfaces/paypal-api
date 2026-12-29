public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountWithBreakdown: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var value: String

        public init(currencyCode: String, value: String) {
            self.currencyCode = currencyCode
            self.value = value
        }
    }
}
