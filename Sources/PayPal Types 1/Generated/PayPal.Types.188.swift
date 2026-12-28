public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferHistory: Hashable, Sendable, JSON.Coded {
        public var offerTime: String?
        public var actor: PayPal.OfferHistory.Actor?
        public var eventType: PayPal.OfferHistory.EventType?
        public var offerType: PayPal.OfferHistory.OfferType?
        public var offerAmount: PayPal.Money?
        public var notes: String?
        public var disputeLifeCycleStage: PayPal.OfferHistory.DisputeLifeCycleStage?

        public init(
            offerTime: String? = nil,
            actor: PayPal.OfferHistory.Actor? = nil,
            eventType: PayPal.OfferHistory.EventType? = nil,
            offerType: PayPal.OfferHistory.OfferType? = nil,
            offerAmount: PayPal.Money? = nil,
            notes: String? = nil,
            disputeLifeCycleStage: PayPal.OfferHistory.DisputeLifeCycleStage? = nil
        ) {
            self.offerTime = offerTime
            self.actor = actor
            self.eventType = eventType
            self.offerType = offerType
            self.offerAmount = offerAmount
            self.notes = notes
            self.disputeLifeCycleStage = disputeLifeCycleStage
        }
    }
}

extension PayPal.OfferHistory.Actor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYER": .buyer
            case "SELLER": .seller
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyer: "BUYER"
        case .seller: "SELLER"
        case .other(let value): value
        }
    }
}

extension PayPal.OfferHistory.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROPOSED": .proposed
            case "ACCEPTED": .accepted
            case "DENIED": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proposed: "PROPOSED"
        case .accepted: "ACCEPTED"
        case .denied: "DENIED"
        case .other(let value): value
        }
    }
}

extension PayPal.OfferHistory.OfferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFUND": .refund
            case "REFUND_WITH_RETURN": .refundWithReturn
            case "REFUND_WITH_REPLACEMENT": .refundWithReplacement
            case "REPLACEMENT_WITHOUT_REFUND": .replacementWithoutRefund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refund: "REFUND"
        case .refundWithReturn: "REFUND_WITH_RETURN"
        case .refundWithReplacement: "REFUND_WITH_REPLACEMENT"
        case .replacementWithoutRefund: "REPLACEMENT_WITHOUT_REFUND"
        case .other(let value): value
        }
    }
}

extension PayPal.OfferHistory.DisputeLifeCycleStage {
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

extension PayPal.OfferHistory {
    public enum Actor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyer
        case seller
        case other(String)
    }
}

extension PayPal.OfferHistory {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proposed
        case accepted
        case denied
        case other(String)
    }
}

extension PayPal.OfferHistory {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refund
        case refundWithReturn
        case refundWithReplacement
        case replacementWithoutRefund
        case other(String)
    }
}

extension PayPal.OfferHistory {
    public enum DisputeLifeCycleStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case chargeback
        case preArbitration
        case arbitration
        case other(String)
    }
}
