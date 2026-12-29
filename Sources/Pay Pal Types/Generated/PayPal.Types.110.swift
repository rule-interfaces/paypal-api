public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCycleOverride: Hashable, Sendable, JSON.Coded {
        public var sequence: Int64
        public var pricingScheme: PayPal.SubscriptionPricingScheme?
        public var totalCycles: Int64?

        public init(sequence: Int64, pricingScheme: PayPal.SubscriptionPricingScheme? = nil, totalCycles: Int64? = nil) {
            self.sequence = sequence
            self.pricingScheme = pricingScheme
            self.totalCycles = totalCycles
        }
    }
}
