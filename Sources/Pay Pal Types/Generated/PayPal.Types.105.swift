public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var billingCycles: [PayPal.VaultBillingCycle]
        public var oneTimeCharges: PayPal.OneTimeCharges
        public var product: JSON?
        public var name: String?

        public init(billingCycles: [PayPal.VaultBillingCycle], oneTimeCharges: PayPal.OneTimeCharges, product: JSON? = nil, name: String? = nil) {
            self.billingCycles = billingCycles
            self.oneTimeCharges = oneTimeCharges
            self.product = product
            self.name = name
        }
    }
}
