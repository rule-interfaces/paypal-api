public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralEmail: Hashable, Sendable, JSON.Coded {
        public let type: PayPal.ReferralEmail.TypeValue
        public var email: String

        public init(email: String) {
            self.email = email
            self.type = .customerService
        }

        private init(type: PayPal.ReferralEmail.TypeValue, email: String) {
            self.type = type
            self.email = email
        }
    }
}

extension PayPal.ReferralEmail.TypeValue {
    public var description: String { rawValue }
}

extension PayPal.ReferralEmail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerService = "CUSTOMER_SERVICE"
    }
}
