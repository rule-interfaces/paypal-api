public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalancesResponse: Hashable, Sendable, JSON.Coded {
        public var balances: [PayPal.BalanceDetail]?
        public var accountId: String?
        public var asOfTime: String?
        public var lastRefreshTime: String?

        public init(balances: [PayPal.BalanceDetail]? = nil, accountId: String? = nil, asOfTime: String? = nil, lastRefreshTime: String? = nil) {
            self.balances = balances
            self.accountId = accountId
            self.asOfTime = asOfTime
            self.lastRefreshTime = lastRefreshTime
        }
    }
}
