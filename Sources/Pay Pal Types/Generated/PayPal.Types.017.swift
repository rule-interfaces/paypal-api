public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EligibilityPurchaseUnitRequest: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.AmountWithBreakdown?
        public var payee: PayPal.PaymentsPayee?

        public init(amount: PayPal.AmountWithBreakdown? = nil, payee: PayPal.PaymentsPayee? = nil) {
            self.amount = amount
            self.payee = payee
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindEligibleMethodsResponse: Hashable, Sendable, JSON.Coded {
        public var eligibleMethods: PayPal.PaymentMethods?
        public var paymentTokens: [PayPal.PaymentToken]?

        public init(eligibleMethods: PayPal.PaymentMethods? = nil, paymentTokens: [PayPal.PaymentToken]? = nil) {
            self.eligibleMethods = eligibleMethods
            self.paymentTokens = paymentTokens
        }
    }
}
