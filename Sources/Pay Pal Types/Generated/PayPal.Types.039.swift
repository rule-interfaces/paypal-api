public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTokenResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var customer: PayPal.VaultCustomer?
        public var paymentSource: PayPal.VaultPaymentSource?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(id: String? = nil, customer: PayPal.VaultCustomer? = nil, paymentSource: PayPal.VaultPaymentSource? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.id = id
            self.customer = customer
            self.paymentSource = paymentSource
            self.links = links
        }
    }
}
