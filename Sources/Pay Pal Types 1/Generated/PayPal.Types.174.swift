public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferMethod: Hashable, Sendable, JSON.Coded {
        public var transferMethodType: PayPal.TransferMethod.TransferMethodType?
        public var currencies: [String]?

        public init(transferMethodType: PayPal.TransferMethod.TransferMethodType? = nil, currencies: [String]? = nil) {
            self.transferMethodType = transferMethodType
            self.currencies = currencies
        }
    }
}

extension PayPal.TransferMethod.TransferMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_ACCOUNT": .bankAccount
            case "PAYPAL": .paypal
            case "VENMO": .venmo
            case "WIRE_ACCOUNT": .wireAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "BANK_ACCOUNT"
        case .paypal: "PAYPAL"
        case .venmo: "VENMO"
        case .wireAccount: "WIRE_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension PayPal.TransferMethod {
    public enum TransferMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case paypal
        case venmo
        case wireAccount
        case other(String)
    }
}
