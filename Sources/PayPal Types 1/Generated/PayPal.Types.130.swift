public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedResponseOptions: Hashable, Sendable, JSON.Coded {
        public var acknowledgeReturnItem: PayPal.AcknowledgeReturnItemResponseOptions?
        public var acceptClaim: PayPal.AcceptClaimResponseOptions?
        public var makeOffer: PayPal.MakeOfferResponseOptions?

        public init(
            acknowledgeReturnItem: PayPal.AcknowledgeReturnItemResponseOptions? = nil,
            acceptClaim: PayPal.AcceptClaimResponseOptions? = nil,
            makeOffer: PayPal.MakeOfferResponseOptions? = nil
        ) {
            self.acknowledgeReturnItem = acknowledgeReturnItem
            self.acceptClaim = acceptClaim
            self.makeOffer = makeOffer
        }
    }
}
