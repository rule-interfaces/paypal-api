public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePricingSchemeRequest: Hashable, Sendable, JSON.Coded {
        public var billingCycleSequence: Int64
        public var pricingScheme: PayPal.SubscriptionPricingScheme

        public init(billingCycleSequence: Int64, pricingScheme: PayPal.SubscriptionPricingScheme) {
            self.billingCycleSequence = billingCycleSequence
            self.pricingScheme = pricingScheme
        }
    }
}
