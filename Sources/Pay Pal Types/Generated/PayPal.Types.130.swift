public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var vault: PayPal.VaultResponse?

        public init(vault: PayPal.VaultResponse? = nil) {
            self.vault = vault
        }
    }
}
