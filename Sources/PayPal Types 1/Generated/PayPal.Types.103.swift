public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrencyRange: Hashable, Sendable, JSON.Coded {
        public var minimumAmount: PayPal.Money?
        public var maximumAmount: PayPal.Money?

        public init(minimumAmount: PayPal.Money? = nil, maximumAmount: PayPal.Money? = nil) {
            self.minimumAmount = minimumAmount
            self.maximumAmount = maximumAmount
        }
    }
}
