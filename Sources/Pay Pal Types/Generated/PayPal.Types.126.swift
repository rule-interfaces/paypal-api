public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCollection: Hashable, Sendable, JSON.Coded {
        public var authorizations: [PayPal.AuthorizationWithAdditionalData]?
        public var captures: [PayPal.Capture]?
        public var refunds: [PayPal.Refund]?

        public init(authorizations: [PayPal.AuthorizationWithAdditionalData]? = nil, captures: [PayPal.Capture]? = nil, refunds: [PayPal.Refund]? = nil) {
            self.authorizations = authorizations
            self.captures = captures
            self.refunds = refunds
        }
    }
}
