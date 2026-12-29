public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanOverride: Hashable, Sendable, JSON.Coded {
        public var billingCycles: [PayPal.BillingCycleOverride]?
        public var paymentPreferences: PayPal.PaymentPreferencesOverride?
        public var taxes: PayPal.TaxesOverride?

        public init(billingCycles: [PayPal.BillingCycleOverride]? = nil, paymentPreferences: PayPal.PaymentPreferencesOverride? = nil, taxes: PayPal.TaxesOverride? = nil) {
            self.billingCycles = billingCycles
            self.paymentPreferences = paymentPreferences
            self.taxes = taxes
        }
    }
}
