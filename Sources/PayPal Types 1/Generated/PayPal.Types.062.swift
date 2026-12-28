public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikSeamless: Hashable, Sendable, JSON.Coded {
        public var authCode: String

        public init(authCode: String) {
            self.authCode = authCode
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikOneClick: Hashable, Sendable, JSON.Coded {
        public var consumerReference: String
        public var authCode: String?
        public var aliasLabel: String?
        public var aliasKey: String?

        public init(consumerReference: String, authCode: String? = nil, aliasLabel: String? = nil, aliasKey: String? = nil) {
            self.consumerReference = consumerReference
            self.authCode = authCode
            self.aliasLabel = aliasLabel
            self.aliasKey = aliasKey
        }
    }
}
