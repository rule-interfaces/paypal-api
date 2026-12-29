public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionCardAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var vault: PayPal.SubscriptionVaultResponse?

        public init(vault: PayPal.SubscriptionVaultResponse? = nil) {
            self.vault = vault
        }
    }
}
