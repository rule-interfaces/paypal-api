public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardFromRequest: Hashable, Sendable, JSON.Coded {
        public var expiry: String?
        public var lastDigits: String?

        public init(expiry: String? = nil, lastDigits: String? = nil) {
            self.expiry = expiry
            self.lastDigits = lastDigits
        }
    }
}
