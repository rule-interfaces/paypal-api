public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discount: Hashable, Sendable, JSON.Coded {
        public var percent: String?
        public var amount: PayPal.Money?

        public init(percent: String? = nil, amount: PayPal.Money? = nil) {
            self.percent = percent
            self.amount = amount
        }
    }
}
