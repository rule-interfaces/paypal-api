public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicingAmountWithBreakdown: Hashable, Sendable, JSON.Coded {
        public var itemTotal: PayPal.Money?
        public var discount: PayPal.AggregatedDiscount?
        public var taxTotal: PayPal.Money?
        public var shipping: PayPal.ShippingCost?
        public var custom: PayPal.CustomAmount?

        public init(
            itemTotal: PayPal.Money? = nil,
            discount: PayPal.AggregatedDiscount? = nil,
            taxTotal: PayPal.Money? = nil,
            shipping: PayPal.ShippingCost? = nil,
            custom: PayPal.CustomAmount? = nil
        ) {
            self.itemTotal = itemTotal
            self.discount = discount
            self.taxTotal = taxTotal
            self.shipping = shipping
            self.custom = custom
        }
    }
}
