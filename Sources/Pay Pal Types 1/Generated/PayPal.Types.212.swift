public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionCustomer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var emailAddress: String?
        public var phone: PayPal.VaultPhoneWithType?

        public init(id: String? = nil, emailAddress: String? = nil, phone: PayPal.VaultPhoneWithType? = nil) {
            self.id = id
            self.emailAddress = emailAddress
            self.phone = phone
        }
    }
}
