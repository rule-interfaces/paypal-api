public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsRefund: Hashable, Sendable, JSON.Coded {
        public var status: PayPal.PaymentsRefund.Status?
        public var statusDetails: PayPal.RefundStatusDetails?
        public var id: String?
        public var amount: PayPal.Money?
        public var invoiceId: String?
        public var customId: String?
        public var acquirerReferenceNumber: String?
        public var noteToPayer: String?
        public var sellerPayableBreakdown: PayPal.PaymentsRefund.SellerPayableBreakdown?
        public var payer: PayPal.PaymentsPayeeBase?
        public var links: [PayPal.RequestLink]?
        public var createTime: String?
        public var updateTime: String?

        public init(
            status: PayPal.PaymentsRefund.Status? = nil,
            statusDetails: PayPal.RefundStatusDetails? = nil,
            id: String? = nil,
            amount: PayPal.Money? = nil,
            invoiceId: String? = nil,
            customId: String? = nil,
            acquirerReferenceNumber: String? = nil,
            noteToPayer: String? = nil,
            sellerPayableBreakdown: PayPal.PaymentsRefund.SellerPayableBreakdown? = nil,
            payer: PayPal.PaymentsPayeeBase? = nil,
            links: [PayPal.RequestLink]? = nil,
            createTime: String? = nil,
            updateTime: String? = nil
        ) {
            self.status = status
            self.statusDetails = statusDetails
            self.id = id
            self.amount = amount
            self.invoiceId = invoiceId
            self.customId = customId
            self.acquirerReferenceNumber = acquirerReferenceNumber
            self.noteToPayer = noteToPayer
            self.sellerPayableBreakdown = sellerPayableBreakdown
            self.payer = payer
            self.links = links
            self.createTime = createTime
            self.updateTime = updateTime
        }
    }
}

extension PayPal.PaymentsRefund.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "FAILED": .failed
            case "PENDING": .pending
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .failed: "FAILED"
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentsRefund {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case failed
        case pending
        case completed
        case other(String)
    }
}

extension PayPal.PaymentsRefund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerPayableBreakdown: Hashable, Sendable, JSON.Coded {
        public var grossAmount: PayPal.Money?
        public var paypalFee: PayPal.Money?
        public var paypalFeeInReceivableCurrency: PayPal.Money?
        public var netAmount: PayPal.Money?
        public var netAmountInReceivableCurrency: PayPal.Money?
        public var platformFees: [PayPal.PaymentsPlatformFee]?
        public var netAmountBreakdown: [PayPal.NetAmountBreakdownItem]?
        public var totalRefundedAmount: PayPal.Money?

        public init(
            grossAmount: PayPal.Money? = nil,
            paypalFee: PayPal.Money? = nil,
            paypalFeeInReceivableCurrency: PayPal.Money? = nil,
            netAmount: PayPal.Money? = nil,
            netAmountInReceivableCurrency: PayPal.Money? = nil,
            platformFees: [PayPal.PaymentsPlatformFee]? = nil,
            netAmountBreakdown: [PayPal.NetAmountBreakdownItem]? = nil,
            totalRefundedAmount: PayPal.Money? = nil
        ) {
            self.grossAmount = grossAmount
            self.paypalFee = paypalFee
            self.paypalFeeInReceivableCurrency = paypalFeeInReceivableCurrency
            self.netAmount = netAmount
            self.netAmountInReceivableCurrency = netAmountInReceivableCurrency
            self.platformFees = platformFees
            self.netAmountBreakdown = netAmountBreakdown
            self.totalRefundedAmount = totalRefundedAmount
        }
    }
}
