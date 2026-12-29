public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingCost: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money?
        public var tax: PayPal.Tax?

        public init(amount: PayPal.Money? = nil, tax: PayPal.Tax? = nil) {
            self.amount = amount
            self.tax = tax
        }
    }
}
