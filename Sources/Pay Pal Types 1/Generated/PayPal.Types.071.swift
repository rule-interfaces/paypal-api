public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationStatusDetails: Hashable, Sendable, JSON.Coded {
        public var reason: PayPal.AuthorizationStatusDetails.Reason?

        public init(reason: PayPal.AuthorizationStatusDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension PayPal.AuthorizationStatusDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_REVIEW": .pendingReview
            case "DECLINED_BY_RISK_FRAUD_FILTERS": .declinedByRiskFraudFilters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingReview: "PENDING_REVIEW"
        case .declinedByRiskFraudFilters: "DECLINED_BY_RISK_FRAUD_FILTERS"
        case .other(let value): value
        }
    }
}

extension PayPal.AuthorizationStatusDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingReview
        case declinedByRiskFraudFilters
        case other(String)
    }
}
