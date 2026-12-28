public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bancontact: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var countryCode: String?
        public var bic: String?
        public var ibanLastChars: String?
        public var cardLastDigits: String?

        public init(name: String? = nil, countryCode: String? = nil, bic: String? = nil, ibanLastChars: String? = nil, cardLastDigits: String? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.bic = bic
            self.ibanLastChars = ibanLastChars
            self.cardLastDigits = cardLastDigits
        }
    }
}
