public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blik: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var countryCode: String?
        public var email: String?
        public var oneClick: PayPal.BlikOneClickResponse?

        public init(name: String? = nil, countryCode: String? = nil, email: String? = nil, oneClick: PayPal.BlikOneClickResponse? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.email = email
            self.oneClick = oneClick
        }
    }
}
