public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuctionInfo: Hashable, Sendable, JSON.Coded {
        public var auctionSite: String?
        public var auctionItemSite: String?
        public var auctionBuyerId: String?
        public var auctionClosingDate: String?

        public init(auctionSite: String? = nil, auctionItemSite: String? = nil, auctionBuyerId: String? = nil, auctionClosingDate: String? = nil) {
            self.auctionSite = auctionSite
            self.auctionItemSite = auctionItemSite
            self.auctionBuyerId = auctionBuyerId
            self.auctionClosingDate = auctionClosingDate
        }
    }
}
