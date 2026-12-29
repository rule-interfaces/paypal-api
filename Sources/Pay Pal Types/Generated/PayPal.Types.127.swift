public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var vault: PayPal.CardVaultResponse?

        public init(vault: PayPal.CardVaultResponse? = nil) {
            self.vault = vault
        }
    }
}
