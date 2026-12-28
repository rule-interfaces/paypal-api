public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikOneClickResponse: Hashable, Sendable, JSON.Coded {
        public var consumerReference: String?

        public init(consumerReference: String? = nil) {
            self.consumerReference = consumerReference
        }
    }
}
