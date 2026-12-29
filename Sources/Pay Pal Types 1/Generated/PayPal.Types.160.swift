public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExchangeRate: Hashable, Sendable, JSON.Coded {
        public var sourceCurrency: String?
        public var targetCurrency: String?
        public var value: String?

        public init(sourceCurrency: String? = nil, targetCurrency: String? = nil, value: String? = nil) {
            self.sourceCurrency = sourceCurrency
            self.targetCurrency = targetCurrency
            self.value = value
        }
    }
}
