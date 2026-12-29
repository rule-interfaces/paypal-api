public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePay: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var token: String?
        public var name: String?
        public var emailAddress: String?
        public var phoneNumber: PayPal.ApplePay.PhoneNumber?
        public var card: PayPal.ApplePayCardResponse?
        public var attributes: PayPal.ApplePayAttributesResponse?
        public var storedCredential: PayPal.CardStoredCredential?

        @inline(never)
        public init(
            id: String? = nil,
            token: String? = nil,
            name: String? = nil,
            emailAddress: String? = nil,
            phoneNumber: PayPal.ApplePay.PhoneNumber? = nil,
            card: PayPal.ApplePayCardResponse? = nil,
            attributes: PayPal.ApplePayAttributesResponse? = nil,
            storedCredential: PayPal.CardStoredCredential? = nil
        ) {
            self.id = id
            self.token = token
            self.name = name
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.card = card
            self.attributes = attributes
            self.storedCredential = storedCredential
        }
    }
}

extension PayPal.ApplePay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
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
