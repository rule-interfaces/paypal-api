public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayAttributes: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.Customer?
        public var vault: PayPal.V3VaultInstructionBase?

        public init(customer: PayPal.Customer? = nil, vault: PayPal.V3VaultInstructionBase? = nil) {
            self.customer = customer
            self.vault = vault
        }
    }
}
