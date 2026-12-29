public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedDiscount: Hashable, Sendable, JSON.Coded {
        public var invoiceDiscount: PayPal.Discount?
        public var itemDiscount: PayPal.Money?

        public init(invoiceDiscount: PayPal.Discount? = nil, itemDiscount: PayPal.Money? = nil) {
            self.invoiceDiscount = invoiceDiscount
            self.itemDiscount = itemDiscount
        }
    }
}
