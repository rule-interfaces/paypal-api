public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionCardAttributes: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.SubscriptionCustomer?
        public var vault: PayPal.VaultInstructionBase?
        public var verification: PayPal.CardVerification?

        public init(customer: PayPal.SubscriptionCustomer? = nil, vault: PayPal.VaultInstructionBase? = nil, verification: PayPal.CardVerification? = nil) {
            self.customer = customer
            self.vault = vault
            self.verification = verification
        }
    }
}
