public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetAmountBreakdownItem: Hashable, Sendable, JSON.Coded {
        public var payableAmount: PayPal.Money?
        public var convertedAmount: PayPal.Money?
        public var exchangeRate: PayPal.ExchangeRate?

        public init(payableAmount: PayPal.Money? = nil, convertedAmount: PayPal.Money? = nil, exchangeRate: PayPal.ExchangeRate? = nil) {
            self.payableAmount = payableAmount
            self.convertedAmount = convertedAmount
            self.exchangeRate = exchangeRate
        }
    }
}
