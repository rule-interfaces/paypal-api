public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money
        public var time: String

        public init(amount: PayPal.Money, time: String) {
            self.amount = amount
            self.time = time
        }
    }
}
