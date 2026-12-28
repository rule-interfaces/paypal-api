public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssuranceDetails: Hashable, Sendable, JSON.Coded {
        public var accountVerified: Bool?
        public var cardHolderAuthenticated: Bool?

        public init(accountVerified: Bool? = nil, cardHolderAuthenticated: Bool? = nil) {
            self.accountVerified = accountVerified
            self.cardHolderAuthenticated = cardHolderAuthenticated
        }
    }
}
