public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformFee: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money
        public var payee: PayPal.PayeeBase?

        public init(amount: PayPal.Money, payee: PayPal.PayeeBase? = nil) {
            self.amount = amount
            self.payee = payee
        }
    }
}
