public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: String

        public init(currency: String, value: String) {
            self.currency = currency
            self.value = value
        }
    }
}
