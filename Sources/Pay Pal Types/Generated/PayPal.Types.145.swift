public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDisputesProperties: Hashable, Sendable, JSON.Coded {
        public var duplicateTransaction: PayPal.DuplicateTransaction?
        public var incorrectTransactionAmount: PayPal.IncorrectTransactionAmount?
        public var paymentByOtherMeans: PayPal.PaymentByOtherMeans?
        public var creditNotProcessed: PayPal.CreditNotProcessed?
        public var canceledRecurringBilling: PayPal.CanceledRecurringBilling?

        @inline(never)
        public init(
            duplicateTransaction: PayPal.DuplicateTransaction? = nil,
            incorrectTransactionAmount: PayPal.IncorrectTransactionAmount? = nil,
            paymentByOtherMeans: PayPal.PaymentByOtherMeans? = nil,
            creditNotProcessed: PayPal.CreditNotProcessed? = nil,
            canceledRecurringBilling: PayPal.CanceledRecurringBilling? = nil
        ) {
            self.duplicateTransaction = duplicateTransaction
            self.incorrectTransactionAmount = incorrectTransactionAmount
            self.paymentByOtherMeans = paymentByOtherMeans
            self.creditNotProcessed = creditNotProcessed
            self.canceledRecurringBilling = canceledRecurringBilling
        }
    }
}
