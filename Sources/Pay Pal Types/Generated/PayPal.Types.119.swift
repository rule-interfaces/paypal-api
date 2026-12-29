public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionDetail: Hashable, Sendable, JSON.Coded {
        public var transactionInfo: PayPal.ReportingTransactionInfo?
        public var payerInfo: PayPal.PayerInfo?
        public var shippingInfo: PayPal.ShippingInfo?
        public var cartInfo: PayPal.CartInfo?
        public var storeInfo: PayPal.StoreInfo?
        public var auctionInfo: PayPal.AuctionInfo?
        public var incentiveInfo: PayPal.IncentiveInfo?

        @inline(never)
        public init(
            transactionInfo: PayPal.ReportingTransactionInfo? = nil,
            payerInfo: PayPal.PayerInfo? = nil,
            shippingInfo: PayPal.ShippingInfo? = nil,
            cartInfo: PayPal.CartInfo? = nil,
            storeInfo: PayPal.StoreInfo? = nil,
            auctionInfo: PayPal.AuctionInfo? = nil,
            incentiveInfo: PayPal.IncentiveInfo? = nil
        ) {
            self.transactionInfo = transactionInfo
            self.payerInfo = payerInfo
            self.shippingInfo = shippingInfo
            self.cartInfo = cartInfo
            self.storeInfo = storeInfo
            self.auctionInfo = auctionInfo
            self.incentiveInfo = incentiveInfo
        }
    }
}
