public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardAttributes: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.CardCustomer?
        public var vault: PayPal.VaultInstructionBase?
        public var verification: PayPal.CardVerification?

        public init(customer: PayPal.CardCustomer? = nil, vault: PayPal.VaultInstructionBase? = nil, verification: PayPal.CardVerification? = nil) {
            self.customer = customer
            self.vault = vault
            self.verification = verification
        }
    }
}
