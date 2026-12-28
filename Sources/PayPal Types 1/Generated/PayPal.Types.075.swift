public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptureStatusDetails: Hashable, Sendable, JSON.Coded {
        public var reason: PayPal.CaptureStatusDetails.Reason?

        public init(reason: PayPal.CaptureStatusDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension PayPal.CaptureStatusDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYER_COMPLAINT": .buyerComplaint
            case "CHARGEBACK": .chargeback
            case "ECHECK": .echeck
            case "INTERNATIONAL_WITHDRAWAL": .internationalWithdrawal
            case "OTHER": .other
            case "PENDING_REVIEW": .pendingReview
            case "RECEIVING_PREFERENCE_MANDATES_MANUAL_ACTION": .receivingPreferenceMandatesManualAction
            case "REFUNDED": .refunded
            case "TRANSACTION_APPROVED_AWAITING_FUNDING": .transactionApprovedAwaitingFunding
            case "UNILATERAL": .unilateral
            case "VERIFICATION_REQUIRED": .verificationRequired
            case "DECLINED_BY_RISK_FRAUD_FILTERS": .declinedByRiskFraudFilters
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyerComplaint: "BUYER_COMPLAINT"
        case .chargeback: "CHARGEBACK"
        case .echeck: "ECHECK"
        case .internationalWithdrawal: "INTERNATIONAL_WITHDRAWAL"
        case .other: "OTHER"
        case .pendingReview: "PENDING_REVIEW"
        case .receivingPreferenceMandatesManualAction: "RECEIVING_PREFERENCE_MANDATES_MANUAL_ACTION"
        case .refunded: "REFUNDED"
        case .transactionApprovedAwaitingFunding: "TRANSACTION_APPROVED_AWAITING_FUNDING"
        case .unilateral: "UNILATERAL"
        case .verificationRequired: "VERIFICATION_REQUIRED"
        case .declinedByRiskFraudFilters: "DECLINED_BY_RISK_FRAUD_FILTERS"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.CaptureStatusDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerComplaint
        case chargeback
        case echeck
        case internationalWithdrawal
        case other
        case pendingReview
        case receivingPreferenceMandatesManualAction
        case refunded
        case transactionApprovedAwaitingFunding
        case unilateral
        case verificationRequired
        case declinedByRiskFraudFilters
        case otherValue(String)
    }
}
