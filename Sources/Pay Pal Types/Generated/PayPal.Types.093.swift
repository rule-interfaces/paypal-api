public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingInfo: Hashable, Sendable, JSON.Coded {
        public var businessName: String?
        public var name: PayPal.InvoicingName?
        public var address: PayPal.InvoicingAddressPortable?
        public var emailAddress: String?
        public var phones: [PayPal.PhoneDetail]?
        public var additionalInfo: String?
        public var language: String?

        public init(
            businessName: String? = nil,
            name: PayPal.InvoicingName? = nil,
            address: PayPal.InvoicingAddressPortable? = nil,
            emailAddress: String? = nil,
            phones: [PayPal.PhoneDetail]? = nil,
            additionalInfo: String? = nil,
            language: String? = nil
        ) {
            self.businessName = businessName
            self.name = name
            self.address = address
            self.emailAddress = emailAddress
            self.phones = phones
            self.additionalInfo = additionalInfo
            self.language = language
        }
    }
}
