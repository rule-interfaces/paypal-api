public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxesOverride: Hashable, Sendable, JSON.Coded {
        public var percentage: String?
        public var inclusive: Bool?

        public init(percentage: String? = nil, inclusive: Bool? = nil) {
            self.percentage = percentage
            self.inclusive = inclusive
        }
    }
}
