public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CobrandedCard: Hashable, Sendable, JSON.Coded {
        public var labels: [String]?
        public var payee: PayPal.CobrandedCard.Payee?
        public var amount: PayPal.Money?

        public init(labels: [String]? = nil, payee: PayPal.CobrandedCard.Payee? = nil, amount: PayPal.Money? = nil) {
            self.labels = labels
            self.payee = payee
            self.amount = amount
        }
    }
}

extension PayPal.CobrandedCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payee: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var merchantId: String?

        public init(emailAddress: String? = nil, merchantId: String? = nil) {
            self.emailAddress = emailAddress
            self.merchantId = merchantId
        }
    }
}
