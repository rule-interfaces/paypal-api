public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethods: Hashable, Sendable, JSON.Coded {
        public var paypal: PayPal.Paypal?
        public var venmo: PayPal.Venmo?
        public var paypalCredit: PayPal.PaymentMethodCommon?
        public var paypalPayLater: PayPal.PaymentMethodCommon?

        public init(paypal: PayPal.Paypal? = nil, venmo: PayPal.Venmo? = nil, paypalCredit: PayPal.PaymentMethodCommon? = nil, paypalPayLater: PayPal.PaymentMethodCommon? = nil) {
            self.paypal = paypal
            self.venmo = venmo
            self.paypalCredit = paypalCredit
            self.paypalPayLater = paypalPayLater
        }
    }
}
