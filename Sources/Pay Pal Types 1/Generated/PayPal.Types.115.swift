public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPreferencesOverride: Hashable, Sendable, JSON.Coded {
        public var autoBillOutstanding: Bool?
        public var setupFee: PayPal.Money?
        public var setupFeeFailureAction: PayPal.PaymentPreferencesOverride.SetupFeeFailureAction?
        public var paymentFailureThreshold: Int64?

        public init(
            autoBillOutstanding: Bool? = nil,
            setupFee: PayPal.Money? = nil,
            setupFeeFailureAction: PayPal.PaymentPreferencesOverride.SetupFeeFailureAction? = nil,
            paymentFailureThreshold: Int64? = nil
        ) {
            self.autoBillOutstanding = autoBillOutstanding
            self.setupFee = setupFee
            self.setupFeeFailureAction = setupFeeFailureAction
            self.paymentFailureThreshold = paymentFailureThreshold
        }
    }
}

extension PayPal.PaymentPreferencesOverride.SetupFeeFailureAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINUE": .`continue`
            case "CANCEL": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "CONTINUE"
        case .cancel: "CANCEL"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentPreferencesOverride {
    public enum SetupFeeFailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case cancel
        case other(String)
    }
}
