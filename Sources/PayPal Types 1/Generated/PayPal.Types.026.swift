public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenIdRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: PayPal.TokenIdRequest.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .setupToken
        }

        private init(id: String, type: PayPal.TokenIdRequest.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension PayPal.TokenIdRequest.TypeValue {
    public var description: String { rawValue }
}

extension PayPal.TokenIdRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setupToken = "SETUP_TOKEN"
    }
}
