public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var vault: PayPal.PaypalWalletVaultResponse?
        public var cobrandedCards: [PayPal.CobrandedCard]?

        public init(vault: PayPal.PaypalWalletVaultResponse? = nil, cobrandedCards: [PayPal.CobrandedCard]? = nil) {
            self.vault = vault
            self.cobrandedCards = cobrandedCards
        }
    }
}
