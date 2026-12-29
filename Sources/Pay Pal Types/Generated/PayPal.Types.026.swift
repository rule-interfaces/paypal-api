public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var detail: PayPal.InvoiceDetail
        public var id: String?
        public var parentId: String?
        public var status: PayPal.Invoice.Status?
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
            status: PayPal.Invoice.Status? = nil,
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

extension PayPal.Invoice.Status {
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

extension PayPal.Invoice {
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
