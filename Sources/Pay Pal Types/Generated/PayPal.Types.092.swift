public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentToken: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var paymentSource: PayPal.PaymentToken.PaymentSource?
        public var links: [PayPal.LinkDescription]?

        public init(id: String? = nil, paymentSource: PayPal.PaymentToken.PaymentSource? = nil, links: [PayPal.LinkDescription]? = nil) {
            self.id = id
            self.paymentSource = paymentSource
            self.links = links
        }
    }
}

extension PayPal.PaymentToken.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paypal: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var payerId: String?

        public init(emailAddress: String? = nil, payerId: String? = nil) {
            self.emailAddress = emailAddress
            self.payerId = payerId
        }
    }
}

extension PayPal.PaymentToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
        public var paypal: PayPal.PaymentToken.PaymentSource.Paypal?
        public var venmo: PayPal.VenmoPaymentTokenInfo?

        public init(paypal: PayPal.PaymentToken.PaymentSource.Paypal? = nil, venmo: PayPal.VenmoPaymentTokenInfo? = nil) {
            self.paypal = paypal
            self.venmo = venmo
        }
    }
}
