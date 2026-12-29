public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultPaymentSource: Hashable, Sendable, JSON.Coded {
        public var card: PayPal.VaultCardResponse?
        public var paypal: PayPal.VaultPaypalWalletResponse?
        public var venmo: PayPal.VenmoResponse?
        public var applePay: PayPal.ApplePayPaymentTokenResponse?

        @inline(never)
        public init(card: PayPal.VaultCardResponse? = nil, paypal: PayPal.VaultPaypalWalletResponse? = nil, venmo: PayPal.VenmoResponse? = nil, applePay: PayPal.ApplePayPaymentTokenResponse? = nil) {
            self.card = card
            self.paypal = paypal
            self.venmo = venmo
            self.applePay = applePay
        }
    }
}
