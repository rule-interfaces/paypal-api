public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsSellerReceivableBreakdown: Hashable, Sendable, JSON.Coded {
        public var grossAmount: PayPal.Money
        public var paypalFee: PayPal.Money?
        public var paypalFeeInReceivableCurrency: PayPal.Money?
        public var netAmount: PayPal.Money?
        public var receivableAmount: PayPal.Money?
        public var exchangeRate: PayPal.ExchangeRate?
        public var platformFees: [PayPal.PaymentsPlatformFee]?

        public init(
            grossAmount: PayPal.Money,
            paypalFee: PayPal.Money? = nil,
            paypalFeeInReceivableCurrency: PayPal.Money? = nil,
            netAmount: PayPal.Money? = nil,
            receivableAmount: PayPal.Money? = nil,
            exchangeRate: PayPal.ExchangeRate? = nil,
            platformFees: [PayPal.PaymentsPlatformFee]? = nil
        ) {
            self.grossAmount = grossAmount
            self.paypalFee = paypalFee
            self.paypalFeeInReceivableCurrency = paypalFeeInReceivableCurrency
            self.netAmount = netAmount
            self.receivableAmount = receivableAmount
            self.exchangeRate = exchangeRate
            self.platformFees = platformFees
        }
    }
}
