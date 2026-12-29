public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountWithBreakdown: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var value: String
        public var breakdown: PayPal.AmountBreakdown?

        public init(currencyCode: String, value: String, breakdown: PayPal.AmountBreakdown? = nil) {
            self.currencyCode = currencyCode
            self.value = value
            self.breakdown = breakdown
        }
    }
}
