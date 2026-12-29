public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletCustomer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var emailAddress: String?
        public var phone: PayPal.PhoneWithType?
        public var name: PayPal.PaypalWalletCustomer.Name?
        public var merchantCustomerId: String?

        public init(id: String? = nil, emailAddress: String? = nil, phone: PayPal.PhoneWithType? = nil, name: PayPal.PaypalWalletCustomer.Name? = nil, merchantCustomerId: String? = nil) {
            self.id = id
            self.emailAddress = emailAddress
            self.phone = phone
            self.name = name
            self.merchantCustomerId = merchantCustomerId
        }
    }
}

extension PayPal.PaypalWalletCustomer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var givenName: String?
        public var surname: String?
        public var middleName: String?
        public var suffix: String?
        public var fullName: String?

        public init(prefix: String? = nil, givenName: String? = nil, surname: String? = nil, middleName: String? = nil, suffix: String? = nil, fullName: String? = nil) {
            self.prefix = prefix
            self.givenName = givenName
            self.surname = surname
            self.middleName = middleName
            self.suffix = suffix
            self.fullName = fullName
        }
    }
}
