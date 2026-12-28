public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seller: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var merchantId: String?
        public var name: String?

        public init(email: String? = nil, merchantId: String? = nil, name: String? = nil) {
            self.email = email
            self.merchantId = merchantId
            self.name = name
        }
    }
}
