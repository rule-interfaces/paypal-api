public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var payeePreferred: PayPal.PaymentMethod.PayeePreferred?
        public var standardEntryClassCode: PayPal.PaymentMethod.StandardEntryClassCode?

        public init(payeePreferred: PayPal.PaymentMethod.PayeePreferred? = nil, standardEntryClassCode: PayPal.PaymentMethod.StandardEntryClassCode? = nil) {
            self.payeePreferred = payeePreferred
            self.standardEntryClassCode = standardEntryClassCode
        }
    }
}

extension PayPal.PaymentMethod.PayeePreferred {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNRESTRICTED": .unrestricted
            case "IMMEDIATE_PAYMENT_REQUIRED": .immediatePaymentRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrestricted: "UNRESTRICTED"
        case .immediatePaymentRequired: "IMMEDIATE_PAYMENT_REQUIRED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentMethod.StandardEntryClassCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEL": .tel
            case "WEB": .web
            case "CCD": .ccd
            case "PPD": .ppd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tel: "TEL"
        case .web: "WEB"
        case .ccd: "CCD"
        case .ppd: "PPD"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentMethod {
    public enum PayeePreferred: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrestricted
        case immediatePaymentRequired
        case other(String)
    }
}

extension PayPal.PaymentMethod {
    public enum StandardEntryClassCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tel
        case web
        case ccd
        case ppd
        case other(String)
    }
}
