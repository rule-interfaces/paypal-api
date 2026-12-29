public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectTransactionAmount: Hashable, Sendable, JSON.Coded {
        public var correctTransactionAmount: PayPal.Money?
        public var correctTransactionAsset: PayPal.Cryptocurrency?
        public var correctTransactionTime: String?

        public init(correctTransactionAmount: PayPal.Money? = nil, correctTransactionAsset: PayPal.Cryptocurrency? = nil, correctTransactionTime: String? = nil) {
            self.correctTransactionAmount = correctTransactionAmount
            self.correctTransactionAsset = correctTransactionAsset
            self.correctTransactionTime = correctTransactionTime
        }
    }
}
