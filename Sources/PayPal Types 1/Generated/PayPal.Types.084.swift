public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentTerm: Hashable, Sendable, JSON.Coded {
        public var termType: PayPal.InvoicePaymentTerm.TermType?
        public var dueDate: String?

        public init(termType: PayPal.InvoicePaymentTerm.TermType? = nil, dueDate: String? = nil) {
            self.termType = termType
            self.dueDate = dueDate
        }
    }
}

extension PayPal.InvoicePaymentTerm.TermType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DUE_ON_RECEIPT": .dueOnReceipt
            case "DUE_ON_DATE_SPECIFIED": .dueOnDateSpecified
            case "NET_10": .net10
            case "NET_15": .net15
            case "NET_30": .net30
            case "NET_45": .net45
            case "NET_60": .net60
            case "NET_90": .net90
            case "NO_DUE_DATE": .noDueDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dueOnReceipt: "DUE_ON_RECEIPT"
        case .dueOnDateSpecified: "DUE_ON_DATE_SPECIFIED"
        case .net10: "NET_10"
        case .net15: "NET_15"
        case .net30: "NET_30"
        case .net45: "NET_45"
        case .net60: "NET_60"
        case .net90: "NET_90"
        case .noDueDate: "NO_DUE_DATE"
        case .other(let value): value
        }
    }
}

extension PayPal.InvoicePaymentTerm {
    public enum TermType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dueOnReceipt
        case dueOnDateSpecified
        case net10
        case net15
        case net30
        case net45
        case net60
        case net90
        case noDueDate
        case other(String)
    }
}
