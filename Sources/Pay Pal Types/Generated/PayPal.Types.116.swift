public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Offer: Hashable, Sendable, JSON.Coded {
        public var buyerRequestedAmount: PayPal.Money?
        public var sellerOfferedAmount: PayPal.Money?
        public var offerType: PayPal.Offer.OfferType?
        public var history: [PayPal.OfferHistory]?

        public init(buyerRequestedAmount: PayPal.Money? = nil, sellerOfferedAmount: PayPal.Money? = nil, offerType: PayPal.Offer.OfferType? = nil, history: [PayPal.OfferHistory]? = nil) {
            self.buyerRequestedAmount = buyerRequestedAmount
            self.sellerOfferedAmount = sellerOfferedAmount
            self.offerType = offerType
            self.history = history
        }
    }
}

extension PayPal.Offer.OfferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFUND": .refund
            case "REFUND_WITH_RETURN": .refundWithReturn
            case "REFUND_WITH_REPLACEMENT": .refundWithReplacement
            case "REPLACEMENT_WITHOUT_REFUND": .replacementWithoutRefund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refund: "REFUND"
        case .refundWithReturn: "REFUND_WITH_RETURN"
        case .refundWithReplacement: "REFUND_WITH_REPLACEMENT"
        case .replacementWithoutRefund: "REPLACEMENT_WITHOUT_REFUND"
        case .other(let value): value
        }
    }
}

extension PayPal.Offer {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refund
        case refundWithReturn
        case refundWithReplacement
        case replacementWithoutRefund
        case other(String)
    }
}
