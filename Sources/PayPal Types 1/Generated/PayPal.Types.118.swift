public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionAmountWithBreakdown: Hashable, Sendable, JSON.Coded {
        public var grossAmount: PayPal.Money
        public var totalItemAmount: PayPal.Money?
        public var feeAmount: PayPal.Money?
        public var shippingAmount: PayPal.Money?
        public var taxAmount: PayPal.Money?
        public var netAmount: PayPal.Money?

        public init(
            grossAmount: PayPal.Money,
            totalItemAmount: PayPal.Money? = nil,
            feeAmount: PayPal.Money? = nil,
            shippingAmount: PayPal.Money? = nil,
            taxAmount: PayPal.Money? = nil,
            netAmount: PayPal.Money? = nil
        ) {
            self.grossAmount = grossAmount
            self.totalItemAmount = totalItemAmount
            self.feeAmount = feeAmount
            self.shippingAmount = shippingAmount
            self.taxAmount = taxAmount
            self.netAmount = netAmount
        }
    }
}
