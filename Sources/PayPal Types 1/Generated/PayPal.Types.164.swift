public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoPaymentTokenInfo: Hashable, Sendable, JSON.Coded {
        public var userName: String?

        public init(userName: String? = nil) {
            self.userName = userName
        }
    }
}
