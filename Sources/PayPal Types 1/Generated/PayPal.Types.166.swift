public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAmount: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var amount: PayPal.Money?

        public init(label: String, amount: PayPal.Money? = nil) {
            self.label = label
            self.amount = amount
        }
    }
}
