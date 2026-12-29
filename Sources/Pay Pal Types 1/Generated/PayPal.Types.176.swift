public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneTimeCharges: Hashable, Sendable, JSON.Coded {
        public var totalAmount: PayPal.Money
        public var setupFee: PayPal.Money?
        public var shippingAmount: PayPal.Money?
        public var taxes: PayPal.Money?
        public var productPrice: PayPal.Money?
        public var subtotal: PayPal.Money?

        public init(
            totalAmount: PayPal.Money,
            setupFee: PayPal.Money? = nil,
            shippingAmount: PayPal.Money? = nil,
            taxes: PayPal.Money? = nil,
            productPrice: PayPal.Money? = nil,
            subtotal: PayPal.Money? = nil
        ) {
            self.totalAmount = totalAmount
            self.setupFee = setupFee
            self.shippingAmount = shippingAmount
            self.taxes = taxes
            self.productPrice = productPrice
            self.subtotal = subtotal
        }
    }
}
