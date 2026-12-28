public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutCurrencyConversion: Hashable, Sendable, JSON.Coded {
        public var fromAmount: PayPal.Currency?
        public var toAmount: PayPal.Currency?
        public var exchangeRate: String?

        public init(fromAmount: PayPal.Currency? = nil, toAmount: PayPal.Currency? = nil, exchangeRate: String? = nil) {
            self.fromAmount = fromAmount
            self.toAmount = toAmount
            self.exchangeRate = exchangeRate
        }
    }
}
