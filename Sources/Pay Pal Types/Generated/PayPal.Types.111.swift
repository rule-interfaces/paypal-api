public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscriber: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var payerId: String?
        public var name: PayPal.Subscriber.Name?
        public var phone: PayPal.VaultPhoneWithType?
        public var shippingAddress: PayPal.SubscriptionShippingDetail?
        public var paymentSource: PayPal.SubscriptionPaymentSourceResponse?

        @inline(never)
        public init(
            emailAddress: String? = nil,
            payerId: String? = nil,
            name: PayPal.Subscriber.Name? = nil,
            phone: PayPal.VaultPhoneWithType? = nil,
            shippingAddress: PayPal.SubscriptionShippingDetail? = nil,
            paymentSource: PayPal.SubscriptionPaymentSourceResponse? = nil
        ) {
            self.emailAddress = emailAddress
            self.payerId = payerId
            self.name = name
            self.phone = phone
            self.shippingAddress = shippingAddress
            self.paymentSource = paymentSource
        }
    }
}

extension PayPal.Subscriber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}
