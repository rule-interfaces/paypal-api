public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GooglePay: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var emailAddress: String?
        public var phoneNumber: PayPal.PhoneWithNationalRequiredAndCountryCode?
        public var card: PayPal.GooglePayCardResponse?

        public init(name: String? = nil, emailAddress: String? = nil, phoneNumber: PayPal.PhoneWithNationalRequiredAndCountryCode? = nil, card: PayPal.GooglePayCardResponse? = nil) {
            self.name = name
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.card = card
        }
    }
}
