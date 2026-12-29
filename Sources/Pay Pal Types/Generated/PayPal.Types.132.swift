public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoWalletAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var vault: PayPal.VenmoVaultResponse?

        public init(vault: PayPal.VenmoVaultResponse? = nil) {
            self.vault = vault
        }
    }
}
