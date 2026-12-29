public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MakeOfferResponseOptions: Hashable, Sendable, JSON.Coded {
        public var offerTypes: [PayPal.MakeOfferResponseOptions.OfferTypes]?

        public init(offerTypes: [PayPal.MakeOfferResponseOptions.OfferTypes]? = nil) {
            self.offerTypes = offerTypes
        }
    }
}

extension PayPal.MakeOfferResponseOptions.OfferTypes {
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

extension PayPal.MakeOfferResponseOptions {
    public enum OfferTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refund
        case refundWithReturn
        case refundWithReplacement
        case replacementWithoutRefund
        case other(String)
    }
}
