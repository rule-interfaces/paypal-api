public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPayee: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var merchantId: String?

        public init(emailAddress: String? = nil, merchantId: String? = nil) {
            self.emailAddress = emailAddress
            self.merchantId = merchantId
        }
    }
}
