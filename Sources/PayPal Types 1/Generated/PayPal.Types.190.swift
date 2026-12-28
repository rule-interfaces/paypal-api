public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptClaimResponseOptions: Hashable, Sendable, JSON.Coded {
        public var acceptClaimTypes: [PayPal.AcceptClaimResponseOptions.AcceptClaimTypes]?

        public init(acceptClaimTypes: [PayPal.AcceptClaimResponseOptions.AcceptClaimTypes]? = nil) {
            self.acceptClaimTypes = acceptClaimTypes
        }
    }
}

extension PayPal.AcceptClaimResponseOptions.AcceptClaimTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFUND": .refund
            case "REFUND_WITH_RETURN": .refundWithReturn
            case "PARTIAL_REFUND": .partialRefund
            case "REFUND_WITH_RETURN_SHIPMENT_LABEL": .refundWithReturnShipmentLabel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refund: "REFUND"
        case .refundWithReturn: "REFUND_WITH_RETURN"
        case .partialRefund: "PARTIAL_REFUND"
        case .refundWithReturnShipmentLabel: "REFUND_WITH_RETURN_SHIPMENT_LABEL"
        case .other(let value): value
        }
    }
}

extension PayPal.AcceptClaimResponseOptions {
    public enum AcceptClaimTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refund
        case refundWithReturn
        case partialRefund
        case refundWithReturnShipmentLabel
        case other(String)
    }
}
