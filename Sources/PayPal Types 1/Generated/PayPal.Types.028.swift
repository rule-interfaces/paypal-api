public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Taxes: Hashable, Sendable, JSON.Coded {
        public var percentage: String
        public var inclusive: Bool?

        public init(percentage: String, inclusive: Bool? = nil) {
            self.percentage = percentage
            self.inclusive = inclusive
        }
    }
}
