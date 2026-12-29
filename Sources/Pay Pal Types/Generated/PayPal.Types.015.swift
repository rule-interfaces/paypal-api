public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptureDetails: Hashable, Sendable, JSON.Coded {
        public var status: PayPal.CaptureDetails.Status?
        public var statusDetails: PayPal.CaptureStatusDetails?
        public var id: String?
        public var amount: PayPal.AmountWithBreakdown?
        public var invoiceId: String?
        public var customId: String?
        public var networkTransactionReference: PayPal.NetworkTransaction?
        public var sellerProtection: PayPal.SellerProtection?
        public var finalCapture: Bool?
        public var sellerReceivableBreakdown: PayPal.PaymentsSellerReceivableBreakdown?
        public var disbursementMode: PayPal.CaptureDetails.DisbursementMode?
        public var links: [PayPal.RequestLink]?
        public var processorResponse: PayPal.ProcessorResponse?
        public var createTime: String?
        public var updateTime: String?
        public var supplementaryData: PayPal.PaymentsSupplementaryData?
        public var payee: PayPal.PaymentsPayeeBase?

        @inline(never)
        public init(
            status: PayPal.CaptureDetails.Status? = nil,
            statusDetails: PayPal.CaptureStatusDetails? = nil,
            id: String? = nil,
            amount: PayPal.AmountWithBreakdown? = nil,
            invoiceId: String? = nil,
            customId: String? = nil,
            networkTransactionReference: PayPal.NetworkTransaction? = nil,
            sellerProtection: PayPal.SellerProtection? = nil,
            finalCapture: Bool? = nil,
            sellerReceivableBreakdown: PayPal.PaymentsSellerReceivableBreakdown? = nil,
            disbursementMode: PayPal.CaptureDetails.DisbursementMode? = nil,
            links: [PayPal.RequestLink]? = nil,
            processorResponse: PayPal.ProcessorResponse? = nil,
            createTime: String? = nil,
            updateTime: String? = nil,
            supplementaryData: PayPal.PaymentsSupplementaryData? = nil,
            payee: PayPal.PaymentsPayeeBase? = nil
        ) {
            self.status = status
            self.statusDetails = statusDetails
            self.id = id
            self.amount = amount
            self.invoiceId = invoiceId
            self.customId = customId
            self.networkTransactionReference = networkTransactionReference
            self.sellerProtection = sellerProtection
            self.finalCapture = finalCapture
            self.sellerReceivableBreakdown = sellerReceivableBreakdown
            self.disbursementMode = disbursementMode
            self.links = links
            self.processorResponse = processorResponse
            self.createTime = createTime
            self.updateTime = updateTime
            self.supplementaryData = supplementaryData
            self.payee = payee
        }
    }
}

extension PayPal.CaptureDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETED": .completed
            case "DECLINED": .declined
            case "PARTIALLY_REFUNDED": .partiallyRefunded
            case "PENDING": .pending
            case "REFUNDED": .refunded
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "COMPLETED"
        case .declined: "DECLINED"
        case .partiallyRefunded: "PARTIALLY_REFUNDED"
        case .pending: "PENDING"
        case .refunded: "REFUNDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension PayPal.CaptureDetails.DisbursementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANT": .instant
            case "DELAYED": .delayed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "INSTANT"
        case .delayed: "DELAYED"
        case .other(let value): value
        }
    }
}

extension PayPal.CaptureDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case declined
        case partiallyRefunded
        case pending
        case refunded
        case failed
        case other(String)
    }
}

extension PayPal.CaptureDetails {
    public enum DisbursementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case delayed
        case other(String)
    }
}
