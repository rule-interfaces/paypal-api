public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundStatusDetails: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}
