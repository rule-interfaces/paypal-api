public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateTransaction: Hashable, Sendable, JSON.Coded {
        public var receivedDuplicate: Bool?
        public var originalTransaction: PayPal.TransactionInfo?

        public init(receivedDuplicate: Bool? = nil, originalTransaction: PayPal.TransactionInfo? = nil) {
            self.receivedDuplicate = receivedDuplicate
            self.originalTransaction = originalTransaction
        }
    }
}
