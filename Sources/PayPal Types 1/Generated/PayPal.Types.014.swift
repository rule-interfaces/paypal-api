public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindEligibleMethodsRequestCustomer: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var channel: PayPal.FindEligibleMethodsRequestCustomerChannel?
        public var id: String?
        public var email: String?
        public var phone: PayPal.FindEligibleMethodsRequestCustomer.Phone?

        public init(
            countryCode: String? = nil,
            channel: PayPal.FindEligibleMethodsRequestCustomerChannel? = nil,
            id: String? = nil,
            email: String? = nil,
            phone: PayPal.FindEligibleMethodsRequestCustomer.Phone? = nil
        ) {
            self.countryCode = countryCode
            self.channel = channel
            self.id = id
            self.email = email
            self.phone = phone
        }
    }
}

extension PayPal.FindEligibleMethodsRequestCustomer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phone: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var nationalNumber: String
        public var extensionNumber: String?

        public init(countryCode: String, nationalNumber: String, extensionNumber: String? = nil) {
            self.countryCode = countryCode
            self.nationalNumber = nationalNumber
            self.extensionNumber = extensionNumber
        }
    }
}
