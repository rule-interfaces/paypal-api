public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountBreakdown: Hashable, Sendable, JSON.Coded {
        public var itemTotal: PayPal.Money?
        public var shipping: PayPal.Money?
        public var handling: PayPal.Money?
        public var taxTotal: PayPal.Money?
        public var insurance: PayPal.Money?
        public var shippingDiscount: PayPal.Money?
        public var discount: PayPal.DiscountWithBreakdown?

        public init(
            itemTotal: PayPal.Money? = nil,
            shipping: PayPal.Money? = nil,
            handling: PayPal.Money? = nil,
            taxTotal: PayPal.Money? = nil,
            insurance: PayPal.Money? = nil,
            shippingDiscount: PayPal.Money? = nil,
            discount: PayPal.DiscountWithBreakdown? = nil
        ) {
            self.itemTotal = itemTotal
            self.shipping = shipping
            self.handling = handling
            self.taxTotal = taxTotal
            self.insurance = insurance
            self.shippingDiscount = shippingDiscount
            self.discount = discount
        }
    }
}
