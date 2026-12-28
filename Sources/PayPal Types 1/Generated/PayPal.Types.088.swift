public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialPayment: Hashable, Sendable, JSON.Coded {
        public var allowPartialPayment: Bool?
        public var minimumAmountDue: PayPal.Money?

        public init(allowPartialPayment: Bool? = nil, minimumAmountDue: PayPal.Money? = nil) {
            self.allowPartialPayment = allowPartialPayment
            self.minimumAmountDue = minimumAmountDue
        }
    }
}
