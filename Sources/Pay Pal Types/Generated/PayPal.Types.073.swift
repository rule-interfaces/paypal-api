public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstruction: Hashable, Sendable, JSON.Coded {
        public var platformFees: [PayPal.PlatformFee]?
        public var disbursementMode: PayPal.PaymentInstruction.DisbursementMode?
        public var payeePricingTierId: String?
        public var payeeReceivableFxRateId: String?

        public init(
            platformFees: [PayPal.PlatformFee]? = nil,
            disbursementMode: PayPal.PaymentInstruction.DisbursementMode? = nil,
            payeePricingTierId: String? = nil,
            payeeReceivableFxRateId: String? = nil
        ) {
            self.platformFees = platformFees
            self.disbursementMode = disbursementMode
            self.payeePricingTierId = payeePricingTierId
            self.payeeReceivableFxRateId = payeeReceivableFxRateId
        }
    }
}

extension PayPal.PaymentInstruction.DisbursementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANT": .instant
            case "DELAYED": .delayed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "INSTANT"
        case .delayed: "DELAYED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentInstruction {
    public enum DisbursementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case delayed
        case other(String)
    }
}
