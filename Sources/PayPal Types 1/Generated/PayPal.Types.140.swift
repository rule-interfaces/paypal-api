public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceDetail: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var totalBalance: PayPal.Money
        public var primary: Bool?
        public var availableBalance: PayPal.Money?
        public var withheldBalance: PayPal.Money?

        public init(currency: String, totalBalance: PayPal.Money, primary: Bool? = nil, availableBalance: PayPal.Money? = nil, withheldBalance: PayPal.Money? = nil) {
            self.currency = currency
            self.totalBalance = totalBalance
            self.primary = primary
            self.availableBalance = availableBalance
            self.withheldBalance = withheldBalance
        }
    }
}
