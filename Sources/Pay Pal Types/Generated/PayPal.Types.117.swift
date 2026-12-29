public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportingInfo: Hashable, Sendable, JSON.Coded {
        public var notes: String?
        public var documents: [PayPal.Document]?
        public var source: PayPal.SupportingInfo.Source?
        public var providedTime: String?
        public var disputeLifeCycleStage: PayPal.SupportingInfo.DisputeLifeCycleStage?

        public init(
            notes: String? = nil,
            documents: [PayPal.Document]? = nil,
            source: PayPal.SupportingInfo.Source? = nil,
            providedTime: String? = nil,
            disputeLifeCycleStage: PayPal.SupportingInfo.DisputeLifeCycleStage? = nil
        ) {
            self.notes = notes
            self.documents = documents
            self.source = source
            self.providedTime = providedTime
            self.disputeLifeCycleStage = disputeLifeCycleStage
        }
    }
}

extension PayPal.SupportingInfo.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBMITTED_BY_BUYER": .submittedByBuyer
            case "SUBMITTED_BY_SELLER": .submittedBySeller
            case "SUBMITTED_BY_PARTNER": .submittedByPartner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submittedByBuyer: "SUBMITTED_BY_BUYER"
        case .submittedBySeller: "SUBMITTED_BY_SELLER"
        case .submittedByPartner: "SUBMITTED_BY_PARTNER"
        case .other(let value): value
        }
    }
}

extension PayPal.SupportingInfo.DisputeLifeCycleStage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INQUIRY": .inquiry
            case "CHARGEBACK": .chargeback
            case "PRE_ARBITRATION": .preArbitration
            case "ARBITRATION": .arbitration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "INQUIRY"
        case .chargeback: "CHARGEBACK"
        case .preArbitration: "PRE_ARBITRATION"
        case .arbitration: "ARBITRATION"
        case .other(let value): value
        }
    }
}

extension PayPal.SupportingInfo {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submittedByBuyer
        case submittedBySeller
        case submittedByPartner
        case other(String)
    }
}

extension PayPal.SupportingInfo {
    public enum DisputeLifeCycleStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case chargeback
        case preArbitration
        case arbitration
        case other(String)
    }
}
