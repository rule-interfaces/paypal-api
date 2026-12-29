public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Invoicing.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func create(invoiceId: String, _ request: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create) async throws(PayPal.Failure) -> PayPal.RefundReference
            func delete(invoiceId: String, transactionId: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds: HTTP.Interface {}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/invoices"
        \.invoiceId
        "refunds"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/invoicing/invoices"
        \.invoiceId
        "refunds"
        \.transactionId
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds {
    public enum Request {}
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var method: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.Method
        public var type: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.TypeValue?
        public var refundId: String?
        public var refundDate: String?
        public var amount: PayPal.Money?

        public init(
            method: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.Method,
            type: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.TypeValue? = nil,
            refundId: String? = nil,
            refundDate: String? = nil,
            amount: PayPal.Money? = nil
        ) {
            self.method = method
            self.type = type
            self.refundId = refundId
            self.refundDate = refundDate
            self.amount = amount
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.TypeValue {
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

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.Method {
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

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paypal
        case external
        case other(String)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create {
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
