public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionInfo: Hashable, Sendable, JSON.Coded {
        public var buyerTransactionId: String?
        public var sellerTransactionId: String?
        public var referenceId: String?
        public var createTime: String?
        public var transactionStatus: PayPal.TransactionInfo.TransactionStatus?
        public var grossAmount: PayPal.Money?
        public var grossAsset: PayPal.Cryptocurrency?
        public var invoiceNumber: String?
        public var custom: String?
        public var buyer: PayPal.Buyer?
        public var seller: PayPal.Seller?
        public var items: [PayPal.ItemInfo]?
        public var paymentProcessor: JSON?

        public init(
            buyerTransactionId: String? = nil,
            sellerTransactionId: String? = nil,
            referenceId: String? = nil,
            createTime: String? = nil,
            transactionStatus: PayPal.TransactionInfo.TransactionStatus? = nil,
            grossAmount: PayPal.Money? = nil,
            grossAsset: PayPal.Cryptocurrency? = nil,
            invoiceNumber: String? = nil,
            custom: String? = nil,
            buyer: PayPal.Buyer? = nil,
            seller: PayPal.Seller? = nil,
            items: [PayPal.ItemInfo]? = nil,
            paymentProcessor: JSON? = nil
        ) {
            self.buyerTransactionId = buyerTransactionId
            self.sellerTransactionId = sellerTransactionId
            self.referenceId = referenceId
            self.createTime = createTime
            self.transactionStatus = transactionStatus
            self.grossAmount = grossAmount
            self.grossAsset = grossAsset
            self.invoiceNumber = invoiceNumber
            self.custom = custom
            self.buyer = buyer
            self.seller = seller
            self.items = items
            self.paymentProcessor = paymentProcessor
        }
    }
}

extension PayPal.TransactionInfo.TransactionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETED": .completed
            case "UNCLAIMED": .unclaimed
            case "DENIED": .denied
            case "FAILED": .failed
            case "HELD": .held
            case "PENDING": .pending
            case "PARTIALLY_REFUNDED": .partiallyRefunded
            case "REFUNDED": .refunded
            case "REVERSED": .reversed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "COMPLETED"
        case .unclaimed: "UNCLAIMED"
        case .denied: "DENIED"
        case .failed: "FAILED"
        case .held: "HELD"
        case .pending: "PENDING"
        case .partiallyRefunded: "PARTIALLY_REFUNDED"
        case .refunded: "REFUNDED"
        case .reversed: "REVERSED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension PayPal.TransactionInfo {
    public enum TransactionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case unclaimed
        case denied
        case failed
        case held
        case pending
        case partiallyRefunded
        case refunded
        case reversed
        case cancelled
        case other(String)
    }
}
