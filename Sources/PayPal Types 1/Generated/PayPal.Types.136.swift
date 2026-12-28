public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutBatchHeader: Hashable, Sendable, JSON.Coded {
        public var payoutBatchId: String
        public var batchStatus: PayPal.PayoutBatchHeader.BatchStatus
        public var senderBatchHeader: PayPal.PayoutSenderBatchHeader
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeClosed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fundingSource: String?
        public var amount: PayPal.Currency?
        public var fees: PayPal.Currency?

        public init(
            payoutBatchId: String,
            batchStatus: PayPal.PayoutBatchHeader.BatchStatus,
            senderBatchHeader: PayPal.PayoutSenderBatchHeader,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeClosed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fundingSource: String? = nil,
            amount: PayPal.Currency? = nil,
            fees: PayPal.Currency? = nil
        ) {
            self.payoutBatchId = payoutBatchId
            self.batchStatus = batchStatus
            self.senderBatchHeader = senderBatchHeader
            self.timeCreated = timeCreated
            self.timeCompleted = timeCompleted
            self.timeClosed = timeClosed
            self.fundingSource = fundingSource
            self.amount = amount
            self.fees = fees
        }
    }
}

extension PayPal.PayoutBatchHeader.BatchStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DENIED": .denied
            case "PENDING": .pending
            case "PROCESSING": .processing
            case "SUCCESS": .success
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .denied: "DENIED"
        case .pending: "PENDING"
        case .processing: "PROCESSING"
        case .success: "SUCCESS"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension PayPal.PayoutBatchHeader {
    public enum BatchStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case denied
        case pending
        case processing
        case success
        case canceled
        case other(String)
    }
}
