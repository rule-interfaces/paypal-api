public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerProtection: Hashable, Sendable, JSON.Coded {
        public var status: PayPal.SellerProtection.Status?
        public var disputeCategories: [PayPal.SellerProtection.DisputeCategories]?

        public init(status: PayPal.SellerProtection.Status? = nil, disputeCategories: [PayPal.SellerProtection.DisputeCategories]? = nil) {
            self.status = status
            self.disputeCategories = disputeCategories
        }
    }
}

extension PayPal.SellerProtection.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELIGIBLE": .eligible
            case "PARTIALLY_ELIGIBLE": .partiallyEligible
            case "NOT_ELIGIBLE": .notEligible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "ELIGIBLE"
        case .partiallyEligible: "PARTIALLY_ELIGIBLE"
        case .notEligible: "NOT_ELIGIBLE"
        case .other(let value): value
        }
    }
}

extension PayPal.SellerProtection.DisputeCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITEM_NOT_RECEIVED": .itemNotReceived
            case "UNAUTHORIZED_TRANSACTION": .unauthorizedTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemNotReceived: "ITEM_NOT_RECEIVED"
        case .unauthorizedTransaction: "UNAUTHORIZED_TRANSACTION"
        case .other(let value): value
        }
    }
}

extension PayPal.SellerProtection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case partiallyEligible
        case notEligible
        case other(String)
    }
}

extension PayPal.SellerProtection {
    public enum DisputeCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemNotReceived
        case unauthorizedTransaction
        case other(String)
    }
}
