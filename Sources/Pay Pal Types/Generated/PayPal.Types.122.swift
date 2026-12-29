public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBillingPlan: Hashable, Sendable, JSON.Coded {
        public var billingCycles: [PayPal.BillingCycle]
        public var setupFee: PayPal.Money?
        public var name: String?

        public init(billingCycles: [PayPal.BillingCycle], setupFee: PayPal.Money? = nil, name: String? = nil) {
            self.billingCycles = billingCycles
            self.setupFee = setupFee
            self.name = name
        }
    }
}
