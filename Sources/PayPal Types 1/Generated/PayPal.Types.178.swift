public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingTier: Hashable, Sendable, JSON.Coded {
        public var startingQuantity: String
        public var amount: PayPal.Money
        public var endingQuantity: String?

        public init(startingQuantity: String, amount: PayPal.Money, endingQuantity: String? = nil) {
            self.startingQuantity = startingQuantity
            self.amount = amount
            self.endingQuantity = endingQuantity
        }
    }
}
