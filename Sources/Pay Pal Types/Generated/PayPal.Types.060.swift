public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutItem: Hashable, Sendable, JSON.Coded {
        public var payoutItemId: String
        public var payoutBatchId: String
        public var payoutItem: PayPal.PayoutItemDetail
        public var transactionId: String?
        public var activityId: String?
        public var transactionStatus: PayPal.PayoutItem.TransactionStatus?
        public var payoutItemFee: PayPal.Currency?
        public var senderBatchId: String?
        public var currencyConversion: PayPal.PayoutCurrencyConversion?
        public var timeProcessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errors: PayPal.DisputeError?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            payoutItemId: String,
            payoutBatchId: String,
            payoutItem: PayPal.PayoutItemDetail,
            transactionId: String? = nil,
            activityId: String? = nil,
            transactionStatus: PayPal.PayoutItem.TransactionStatus? = nil,
            payoutItemFee: PayPal.Currency? = nil,
            senderBatchId: String? = nil,
            currencyConversion: PayPal.PayoutCurrencyConversion? = nil,
            timeProcessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errors: PayPal.DisputeError? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.payoutItemId = payoutItemId
            self.payoutBatchId = payoutBatchId
            self.payoutItem = payoutItem
            self.transactionId = transactionId
            self.activityId = activityId
            self.transactionStatus = transactionStatus
            self.payoutItemFee = payoutItemFee
            self.senderBatchId = senderBatchId
            self.currencyConversion = currencyConversion
            self.timeProcessed = timeProcessed
            self.errors = errors
            self.links = links
        }
    }
}

extension PayPal.PayoutItem.TransactionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "FAILED": .failed
            case "PENDING": .pending
            case "UNCLAIMED": .unclaimed
            case "RETURNED": .returned
            case "ONHOLD": .onhold
            case "BLOCKED": .blocked
            case "REFUNDED": .refunded
            case "REVERSED": .reversed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .pending: "PENDING"
        case .unclaimed: "UNCLAIMED"
        case .returned: "RETURNED"
        case .onhold: "ONHOLD"
        case .blocked: "BLOCKED"
        case .refunded: "REFUNDED"
        case .reversed: "REVERSED"
        case .other(let value): value
        }
    }
}

extension PayPal.PayoutItem {
    public enum TransactionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case pending
        case unclaimed
        case returned
        case onhold
        case blocked
        case refunded
        case reversed
        case other(String)
    }
}
