public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientInfo: Hashable, Sendable, JSON.Coded {
        public var billingInfo: PayPal.BillingInfo?
        public var shippingInfo: PayPal.ContactNameAddress?

        @inline(never)
        public init(billingInfo: PayPal.BillingInfo? = nil, shippingInfo: PayPal.ContactNameAddress? = nil) {
            self.billingInfo = billingInfo
            self.shippingInfo = shippingInfo
        }
    }
}
