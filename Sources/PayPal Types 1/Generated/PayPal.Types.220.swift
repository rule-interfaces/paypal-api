public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var line1: String
        public var city: String
        public var countryCode: String
        public var line2: String?
        public var state: String?
        public var postalCode: String?

        public init(line1: String, city: String, countryCode: String, line2: String? = nil, state: String? = nil, postalCode: String? = nil) {
            self.line1 = line1
            self.city = city
            self.countryCode = countryCode
            self.line2 = line2
            self.state = state
            self.postalCode = postalCode
        }
    }
}
