public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoWalletAttributes: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.VenmoWalletCustomer?
        public var vault: PayPal.VaultVenmoWalletBase?

        public init(customer: PayPal.VenmoWalletCustomer? = nil, vault: PayPal.VaultVenmoWalletBase? = nil) {
            self.customer = customer
            self.vault = vault
        }
    }
}
