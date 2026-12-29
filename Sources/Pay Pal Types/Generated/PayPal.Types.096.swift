public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentDetail: Hashable, Sendable, JSON.Coded {
        public var method: PayPal.PaymentDetail.Method
        public var type: PayPal.PaymentDetail.TypeValue?
        public var paymentId: String?
        public var paymentDate: String?
        public var note: String?
        public var amount: PayPal.Money?
        public var shippingInfo: PayPal.ContactNameAddress?

        public init(
            method: PayPal.PaymentDetail.Method,
            type: PayPal.PaymentDetail.TypeValue? = nil,
            paymentId: String? = nil,
            paymentDate: String? = nil,
            note: String? = nil,
            amount: PayPal.Money? = nil,
            shippingInfo: PayPal.ContactNameAddress? = nil
        ) {
            self.method = method
            self.type = type
            self.paymentId = paymentId
            self.paymentDate = paymentDate
            self.note = note
            self.amount = amount
            self.shippingInfo = shippingInfo
        }
    }
}

extension PayPal.PaymentDetail.TypeValue {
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

extension PayPal.PaymentDetail.Method {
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

extension PayPal.PaymentDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paypal
        case external
        case other(String)
    }
}

extension PayPal.PaymentDetail {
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
