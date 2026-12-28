public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanceledRecurringBilling: Hashable, Sendable, JSON.Coded {
        public var expectedRefund: PayPal.Money?
        public var cancellationDetails: PayPal.CancellationDetails?

        public init(expectedRefund: PayPal.Money? = nil, cancellationDetails: PayPal.CancellationDetails? = nil) {
            self.expectedRefund = expectedRefund
            self.cancellationDetails = cancellationDetails
        }
    }
}
