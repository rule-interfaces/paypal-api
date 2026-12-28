public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDetail: Hashable, Sendable, JSON.Coded {
        public var method: PayPal.RefundDetail.Method
        public var type: PayPal.RefundDetail.TypeValue?
        public var refundId: String?
        public var refundDate: String?
        public var amount: PayPal.Money?

        public init(method: PayPal.RefundDetail.Method, type: PayPal.RefundDetail.TypeValue? = nil, refundId: String? = nil, refundDate: String? = nil, amount: PayPal.Money? = nil) {
            self.method = method
            self.type = type
            self.refundId = refundId
            self.refundDate = refundDate
            self.amount = amount
        }
    }
}

extension PayPal.RefundDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYPAL": .paypal
            case "EXTERNAL": .external
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paypal: "PAYPAL"
        case .external: "EXTERNAL"
        case .other(let value): value
        }
    }
}

extension PayPal.RefundDetail.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_TRANSFER": .bankTransfer
            case "CASH": .cash
            case "CHECK": .check
            case "CREDIT_CARD": .creditCard
            case "DEBIT_CARD": .debitCard
            case "PAYPAL": .paypal
            case "WIRE_TRANSFER": .wireTransfer
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankTransfer: "BANK_TRANSFER"
        case .cash: "CASH"
        case .check: "CHECK"
        case .creditCard: "CREDIT_CARD"
        case .debitCard: "DEBIT_CARD"
        case .paypal: "PAYPAL"
        case .wireTransfer: "WIRE_TRANSFER"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.RefundDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paypal
        case external
        case other(String)
    }
}

extension PayPal.RefundDetail {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankTransfer
        case cash
        case check
        case creditCard
        case debitCard
        case paypal
        case wireTransfer
        case other
        case otherValue(String)
    }
}
