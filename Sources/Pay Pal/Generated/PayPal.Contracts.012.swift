public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Invoicing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var payments: PayPalContracts.API.V2.Invoicing.Invoices.Payments { get }
            var refunds: PayPalContracts.API.V2.Invoicing.Invoices.Refunds { get }
            func list(_ query: PayPalContracts.API.V2.Invoicing.Invoices.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.Invoices
            func create(_ request: PayPalContracts.API.V2.Invoicing.Invoices.Request.Create) async throws(PayPal.Failure) -> PayPal.Invoice
            func send(
                invoiceId: String,
                _ request: PayPalContracts.API.V2.Invoicing.Invoices.Request.Send
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.VaultLinkDescription>
            func remind(invoiceId: String, _ request: PayPalContracts.API.V2.Invoicing.Invoices.Request.Remind) async throws(PayPal.Failure)
            func cancel(invoiceId: String, _ request: PayPalContracts.API.V2.Invoicing.Invoices.Request.Cancel) async throws(PayPal.Failure)
            func generateQrCode(invoiceId: String, _ request: PayPalContracts.API.V2.Invoicing.Invoices.Request.GenerateQrCode) async throws(PayPal.Failure) -> [Byte]
            func get(invoiceId: String) async throws(PayPal.Failure) -> PayPal.Invoice
            func replace(
                invoiceId: String,
                _ query: PayPalContracts.API.V2.Invoicing.Invoices.Request.ReplaceQuery,
                _ request: PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace
            ) async throws(PayPal.Failure) -> PayPal.Invoice
            func delete(invoiceId: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices: HTTP.Interface {}

extension PayPalContracts.API.V2.Invoicing.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoicing/invoices"
        HTTP.Query.form(PayPalContracts.API.V2.Invoicing.Invoices.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/invoices"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Request.Create.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/invoices"
        \.invoiceId
        "send"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Request.Send.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.VaultLinkDescription.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.VaultLinkDescription.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Remind: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/invoices"
        \.invoiceId
        "remind"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Request.Remind.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/invoices"
        \.invoiceId
        "cancel"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Request.Cancel.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.GenerateQrCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/invoices"
        \.invoiceId
        "generate-qr-code"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Request.GenerateQrCode.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoicing/invoices"
        \.invoiceId
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/invoicing/invoices"
        \.invoiceId
        HTTP.Query.form(PayPalContracts.API.V2.Invoicing.Invoices.Request.ReplaceQuery.self)
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/invoicing/invoices"
        \.invoiceId
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices {
    public enum Request {}
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?
        public var totalRequired: Bool?
        public var fields: String?

        public init(page: Int64? = nil, pageSize: Int64? = nil, totalRequired: Bool? = nil, fields: String? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.totalRequired = totalRequired
            self.fields = fields
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var detail: PayPal.InvoiceDetail
        public var id: String?
        public var parentId: String?
        public var status: PayPalContracts.API.V2.Invoicing.Invoices.Request.Create.Status?
        public var invoicer: PayPal.InvoicerInfo?
        public var primaryRecipients: [PayPal.RecipientInfo]?
        public var additionalRecipients: [String]?
        public var items: [PayPal.InvoicingItem]?
        public var configuration: PayPal.Configuration?
        public var amount: PayPal.AmountSummaryDetail?
        public var dueAmount: PayPal.Money?
        public var gratuity: PayPal.Money?
        public var payments: PayPal.Payments?
        public var refunds: PayPal.Refunds?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            detail: PayPal.InvoiceDetail,
            id: String? = nil,
            parentId: String? = nil,
            status: PayPalContracts.API.V2.Invoicing.Invoices.Request.Create.Status? = nil,
            invoicer: PayPal.InvoicerInfo? = nil,
            primaryRecipients: [PayPal.RecipientInfo]? = nil,
            additionalRecipients: [String]? = nil,
            items: [PayPal.InvoicingItem]? = nil,
            configuration: PayPal.Configuration? = nil,
            amount: PayPal.AmountSummaryDetail? = nil,
            dueAmount: PayPal.Money? = nil,
            gratuity: PayPal.Money? = nil,
            payments: PayPal.Payments? = nil,
            refunds: PayPal.Refunds? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.detail = detail
            self.id = id
            self.parentId = parentId
            self.status = status
            self.invoicer = invoicer
            self.primaryRecipients = primaryRecipients
            self.additionalRecipients = additionalRecipients
            self.items = items
            self.configuration = configuration
            self.amount = amount
            self.dueAmount = dueAmount
            self.gratuity = gratuity
            self.payments = payments
            self.refunds = refunds
            self.links = links
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var note: String?
        public var sendToInvoicer: Bool?
        public var sendToRecipient: Bool?
        public var additionalRecipients: [String]?

        public init(subject: String? = nil, note: String? = nil, sendToInvoicer: Bool? = nil, sendToRecipient: Bool? = nil, additionalRecipients: [String]? = nil) {
            self.subject = subject
            self.note = note
            self.sendToInvoicer = sendToInvoicer
            self.sendToRecipient = sendToRecipient
            self.additionalRecipients = additionalRecipients
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remind: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var note: String?
        public var sendToInvoicer: Bool?
        public var sendToRecipient: Bool?
        public var additionalRecipients: [String]?

        public init(subject: String? = nil, note: String? = nil, sendToInvoicer: Bool? = nil, sendToRecipient: Bool? = nil, additionalRecipients: [String]? = nil) {
            self.subject = subject
            self.note = note
            self.sendToInvoicer = sendToInvoicer
            self.sendToRecipient = sendToRecipient
            self.additionalRecipients = additionalRecipients
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var note: String?
        public var sendToInvoicer: Bool?
        public var sendToRecipient: Bool?
        public var additionalRecipients: [String]?

        public init(subject: String? = nil, note: String? = nil, sendToInvoicer: Bool? = nil, sendToRecipient: Bool? = nil, additionalRecipients: [String]? = nil) {
            self.subject = subject
            self.note = note
            self.sendToInvoicer = sendToInvoicer
            self.sendToRecipient = sendToRecipient
            self.additionalRecipients = additionalRecipients
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateQrCode: Hashable, Sendable, JSON.Coded {
        public var width: Int64?
        public var height: Int64?
        public var action: String?

        public init(width: Int64? = nil, height: Int64? = nil, action: String? = nil) {
            self.width = width
            self.height = height
            self.action = action
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var sendToRecipient: Bool?
        public var sendToInvoicer: Bool?

        public init(sendToRecipient: Bool? = nil, sendToInvoicer: Bool? = nil) {
            self.sendToRecipient = sendToRecipient
            self.sendToInvoicer = sendToInvoicer
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var detail: PayPal.InvoiceDetail
        public var id: String?
        public var parentId: String?
        public var status: PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace.Status?
        public var invoicer: PayPal.InvoicerInfo?
        public var primaryRecipients: [PayPal.RecipientInfo]?
        public var additionalRecipients: [String]?
        public var items: [PayPal.InvoicingItem]?
        public var configuration: PayPal.Configuration?
        public var amount: PayPal.AmountSummaryDetail?
        public var dueAmount: PayPal.Money?
        public var gratuity: PayPal.Money?
        public var payments: PayPal.Payments?
        public var refunds: PayPal.Refunds?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            detail: PayPal.InvoiceDetail,
            id: String? = nil,
            parentId: String? = nil,
            status: PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace.Status? = nil,
            invoicer: PayPal.InvoicerInfo? = nil,
            primaryRecipients: [PayPal.RecipientInfo]? = nil,
            additionalRecipients: [String]? = nil,
            items: [PayPal.InvoicingItem]? = nil,
            configuration: PayPal.Configuration? = nil,
            amount: PayPal.AmountSummaryDetail? = nil,
            dueAmount: PayPal.Money? = nil,
            gratuity: PayPal.Money? = nil,
            payments: PayPal.Payments? = nil,
            refunds: PayPal.Refunds? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.detail = detail
            self.id = id
            self.parentId = parentId
            self.status = status
            self.invoicer = invoicer
            self.primaryRecipients = primaryRecipients
            self.additionalRecipients = additionalRecipients
            self.items = items
            self.configuration = configuration
            self.amount = amount
            self.dueAmount = dueAmount
            self.gratuity = gratuity
            self.payments = payments
            self.refunds = refunds
            self.links = links
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Invoices.Request.Create.Status {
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

extension PayPalContracts.API.V2.Invoicing.Invoices.Request.Create {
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

extension PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace.Status {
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

extension PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace {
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
