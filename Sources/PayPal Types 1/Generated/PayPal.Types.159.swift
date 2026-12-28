public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedIds: Hashable, Sendable, JSON.Coded {
        public var orderId: String?
        public var authorizationId: String?
        public var captureId: String?

        public init(orderId: String? = nil, authorizationId: String? = nil, captureId: String? = nil) {
            self.orderId = orderId
            self.authorizationId = authorizationId
            self.captureId = captureId
        }
    }
}
