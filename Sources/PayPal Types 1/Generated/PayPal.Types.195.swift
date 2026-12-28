public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayerInfo: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var emailAddress: String?
        public var phoneNumber: PayPal.Phone?
        public var addressStatus: String?
        public var payerStatus: String?
        public var payerName: PayPal.InvoicingName?
        public var countryCode: String?
        public var address: PayPal.Address?

        public init(
            accountId: String? = nil,
            emailAddress: String? = nil,
            phoneNumber: PayPal.Phone? = nil,
            addressStatus: String? = nil,
            payerStatus: String? = nil,
            payerName: PayPal.InvoicingName? = nil,
            countryCode: String? = nil,
            address: PayPal.Address? = nil
        ) {
            self.accountId = accountId
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.addressStatus = addressStatus
            self.payerStatus = payerStatus
            self.payerName = payerName
            self.countryCode = countryCode
            self.address = address
        }
    }
}
