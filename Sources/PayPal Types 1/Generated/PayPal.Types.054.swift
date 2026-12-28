public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trustly: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var countryCode: String?
        public var email: String?
        public var bic: String?
        public var ibanLastChars: String?

        public init(name: String? = nil, countryCode: String? = nil, email: String? = nil, bic: String? = nil, ibanLastChars: String? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.email = email
            self.bic = bic
            self.ibanLastChars = ibanLastChars
        }
    }
}
