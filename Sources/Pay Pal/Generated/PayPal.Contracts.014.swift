public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Invoicing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchInvoices: SearchInvoices.Interface, Sendable {
        public protocol Interface {
            func search(
                _ query: PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.SearchQuery,
                _ request: PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search
            ) async throws(PayPal.Failure) -> PayPal.Invoices
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices: HTTP.Interface {}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/search-invoices"
        HTTP.Query.form(PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.SearchQuery.self)
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices {
    public enum Request {}
}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?
        public var totalRequired: Bool?

        public init(page: Int64? = nil, pageSize: Int64? = nil, totalRequired: Bool? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.totalRequired = totalRequired
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var recipientEmail: String?
        public var recipientFirstName: String?
        public var recipientLastName: String?
        public var recipientBusinessName: String?
        public var invoiceNumber: String?
        public var status: [PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search.Status]?
        public var reference: String?
        public var currencyCode: String?
        public var memo: String?
        public var totalAmountRange: PayPal.AmountRange?
        public var invoiceDateRange: PayPal.DateRange?
        public var dueDateRange: PayPal.DateRange?
        public var paymentDateRange: PayPal.DateTimeRange?
        public var creationDateRange: PayPal.DateTimeRange?
        public var archived: Bool?
        public var fields: [String]?

        public init(
            recipientEmail: String? = nil,
            recipientFirstName: String? = nil,
            recipientLastName: String? = nil,
            recipientBusinessName: String? = nil,
            invoiceNumber: String? = nil,
            status: [PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search.Status]? = nil,
            reference: String? = nil,
            currencyCode: String? = nil,
            memo: String? = nil,
            totalAmountRange: PayPal.AmountRange? = nil,
            invoiceDateRange: PayPal.DateRange? = nil,
            dueDateRange: PayPal.DateRange? = nil,
            paymentDateRange: PayPal.DateTimeRange? = nil,
            creationDateRange: PayPal.DateTimeRange? = nil,
            archived: Bool? = nil,
            fields: [String]? = nil
        ) {
            self.recipientEmail = recipientEmail
            self.recipientFirstName = recipientFirstName
            self.recipientLastName = recipientLastName
            self.recipientBusinessName = recipientBusinessName
            self.invoiceNumber = invoiceNumber
            self.status = status
            self.reference = reference
            self.currencyCode = currencyCode
            self.memo = memo
            self.totalAmountRange = totalAmountRange
            self.invoiceDateRange = invoiceDateRange
            self.dueDateRange = dueDateRange
            self.paymentDateRange = paymentDateRange
            self.creationDateRange = creationDateRange
            self.archived = archived
            self.fields = fields
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "SENT": .sent
            case "SCHEDULED": .scheduled
            case "PAID": .paid
            case "MARKED_AS_PAID": .markedAsPaid
            case "CANCELLED": .cancelled
            case "REFUNDED": .refunded
            case "PARTIALLY_PAID": .partiallyPaid
            case "PARTIALLY_REFUNDED": .partiallyRefunded
            case "MARKED_AS_REFUNDED": .markedAsRefunded
            case "UNPAID": .unpaid
            case "PAYMENT_PENDING": .paymentPending
            case "AUTO_CANCELLED": .autoCancelled
            case "PAID_EXTERNAL": .paidExternal
            case "REFUNDED_EXTERNAL": .refundedExternal
            case "SHARED": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .sent: "SENT"
        case .scheduled: "SCHEDULED"
        case .paid: "PAID"
        case .markedAsPaid: "MARKED_AS_PAID"
        case .cancelled: "CANCELLED"
        case .refunded: "REFUNDED"
        case .partiallyPaid: "PARTIALLY_PAID"
        case .partiallyRefunded: "PARTIALLY_REFUNDED"
        case .markedAsRefunded: "MARKED_AS_REFUNDED"
        case .unpaid: "UNPAID"
        case .paymentPending: "PAYMENT_PENDING"
        case .autoCancelled: "AUTO_CANCELLED"
        case .paidExternal: "PAID_EXTERNAL"
        case .refundedExternal: "REFUNDED_EXTERNAL"
        case .shared: "SHARED"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case sent
        case scheduled
        case paid
        case markedAsPaid
        case cancelled
        case refunded
        case partiallyPaid
        case partiallyRefunded
        case markedAsRefunded
        case unpaid
        case paymentPending
        case autoCancelled
        case paidExternal
        case refundedExternal
        case shared
        case other(String)
    }
}
