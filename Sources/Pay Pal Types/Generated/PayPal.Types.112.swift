public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionBillingInfo: Hashable, Sendable, JSON.Coded {
        public var outstandingBalance: PayPal.Money
        public var failedPaymentsCount: Int64
        public var cycleExecutions: [PayPal.CycleExecution]?
        public var lastPayment: PayPal.LastPaymentDetails?
        public var nextBillingTime: String?
        public var finalPaymentTime: String?
        public var lastFailedPayment: PayPal.FailedPaymentDetails?

        public init(
            outstandingBalance: PayPal.Money,
            failedPaymentsCount: Int64,
            cycleExecutions: [PayPal.CycleExecution]? = nil,
            lastPayment: PayPal.LastPaymentDetails? = nil,
            nextBillingTime: String? = nil,
            finalPaymentTime: String? = nil,
            lastFailedPayment: PayPal.FailedPaymentDetails? = nil
        ) {
            self.outstandingBalance = outstandingBalance
            self.failedPaymentsCount = failedPaymentsCount
            self.cycleExecutions = cycleExecutions
            self.lastPayment = lastPayment
            self.nextBillingTime = nextBillingTime
            self.finalPaymentTime = finalPaymentTime
            self.lastFailedPayment = lastFailedPayment
        }
    }
}
