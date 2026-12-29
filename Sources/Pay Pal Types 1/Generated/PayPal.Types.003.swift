public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: PayPal.Token.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .billingAgreement
        }

        private init(id: String, type: PayPal.Token.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension PayPal.Token.TypeValue {
    public var description: String { rawValue }
}

extension PayPal.Token {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingAgreement = "BILLING_AGREEMENT"
    }
}
