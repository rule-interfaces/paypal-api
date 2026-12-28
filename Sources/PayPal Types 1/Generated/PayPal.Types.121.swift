public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeInfo: Hashable, Sendable, JSON.Coded {
        public var disputeId: String?
        public var createTime: String?
        public var updateTime: String?
        public var reason: PayPal.DisputeInfo.Reason?
        public var status: PayPal.DisputeInfo.Status?
        public var disputeState: PayPal.DisputeInfo.DisputeState?
        public var disputeAmount: PayPal.Money?
        public var disputeAsset: PayPal.Cryptocurrency?
        public var disputeLifeCycleStage: PayPal.DisputeInfo.DisputeLifeCycleStage?
        public var disputeChannel: PayPal.DisputeInfo.DisputeChannel?
        public var buyerResponseDueDate: String?
        public var sellerResponseDueDate: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            disputeId: String? = nil,
            createTime: String? = nil,
            updateTime: String? = nil,
            reason: PayPal.DisputeInfo.Reason? = nil,
            status: PayPal.DisputeInfo.Status? = nil,
            disputeState: PayPal.DisputeInfo.DisputeState? = nil,
            disputeAmount: PayPal.Money? = nil,
            disputeAsset: PayPal.Cryptocurrency? = nil,
            disputeLifeCycleStage: PayPal.DisputeInfo.DisputeLifeCycleStage? = nil,
            disputeChannel: PayPal.DisputeInfo.DisputeChannel? = nil,
            buyerResponseDueDate: String? = nil,
            sellerResponseDueDate: String? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.disputeId = disputeId
            self.createTime = createTime
            self.updateTime = updateTime
            self.reason = reason
            self.status = status
            self.disputeState = disputeState
            self.disputeAmount = disputeAmount
            self.disputeAsset = disputeAsset
            self.disputeLifeCycleStage = disputeLifeCycleStage
            self.disputeChannel = disputeChannel
            self.buyerResponseDueDate = buyerResponseDueDate
            self.sellerResponseDueDate = sellerResponseDueDate
            self.links = links
        }
    }
}

extension PayPal.DisputeInfo.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERCHANDISE_OR_SERVICE_NOT_RECEIVED": .merchandiseOrServiceNotReceived
            case "MERCHANDISE_OR_SERVICE_NOT_AS_DESCRIBED": .merchandiseOrServiceNotAsDescribed
            case "UNAUTHORISED": .unauthorised
            case "CREDIT_NOT_PROCESSED": .creditNotProcessed
            case "DUPLICATE_TRANSACTION": .duplicateTransaction
            case "INCORRECT_AMOUNT": .incorrectAmount
            case "PAYMENT_BY_OTHER_MEANS": .paymentByOtherMeans
            case "CANCELED_RECURRING_BILLING": .canceledRecurringBilling
            case "PROBLEM_WITH_REMITTANCE": .problemWithRemittance
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchandiseOrServiceNotReceived: "MERCHANDISE_OR_SERVICE_NOT_RECEIVED"
        case .merchandiseOrServiceNotAsDescribed: "MERCHANDISE_OR_SERVICE_NOT_AS_DESCRIBED"
        case .unauthorised: "UNAUTHORISED"
        case .creditNotProcessed: "CREDIT_NOT_PROCESSED"
        case .duplicateTransaction: "DUPLICATE_TRANSACTION"
        case .incorrectAmount: "INCORRECT_AMOUNT"
        case .paymentByOtherMeans: "PAYMENT_BY_OTHER_MEANS"
        case .canceledRecurringBilling: "CANCELED_RECURRING_BILLING"
        case .problemWithRemittance: "PROBLEM_WITH_REMITTANCE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.DisputeInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "WAITING_FOR_BUYER_RESPONSE": .waitingForBuyerResponse
            case "WAITING_FOR_SELLER_RESPONSE": .waitingForSellerResponse
            case "UNDER_REVIEW": .underReview
            case "RESOLVED": .resolved
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .waitingForBuyerResponse: "WAITING_FOR_BUYER_RESPONSE"
        case .waitingForSellerResponse: "WAITING_FOR_SELLER_RESPONSE"
        case .underReview: "UNDER_REVIEW"
        case .resolved: "RESOLVED"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.DisputeInfo.DisputeState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN_INQUIRIES": .openInquiries
            case "REQUIRED_ACTION": .requiredAction
            case "REQUIRED_OTHER_PARTY_ACTION": .requiredOtherPartyAction
            case "UNDER_PAYPAL_REVIEW": .underPaypalReview
            case "APPEALABLE": .appealable
            case "RESOLVED": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openInquiries: "OPEN_INQUIRIES"
        case .requiredAction: "REQUIRED_ACTION"
        case .requiredOtherPartyAction: "REQUIRED_OTHER_PARTY_ACTION"
        case .underPaypalReview: "UNDER_PAYPAL_REVIEW"
        case .appealable: "APPEALABLE"
        case .resolved: "RESOLVED"
        case .other(let value): value
        }
    }
}

extension PayPal.DisputeInfo.DisputeLifeCycleStage {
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

extension PayPal.DisputeInfo.DisputeChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTERNAL": .`internal`
            case "EXTERNAL": .external
            case "ALERT": .alert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "INTERNAL"
        case .external: "EXTERNAL"
        case .alert: "ALERT"
        case .other(let value): value
        }
    }
}

extension PayPal.DisputeInfo {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchandiseOrServiceNotReceived
        case merchandiseOrServiceNotAsDescribed
        case unauthorised
        case creditNotProcessed
        case duplicateTransaction
        case incorrectAmount
        case paymentByOtherMeans
        case canceledRecurringBilling
        case problemWithRemittance
        case other
        case otherValue(String)
    }
}

extension PayPal.DisputeInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case waitingForBuyerResponse
        case waitingForSellerResponse
        case underReview
        case resolved
        case other
        case otherValue(String)
    }
}

extension PayPal.DisputeInfo {
    public enum DisputeState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openInquiries
        case requiredAction
        case requiredOtherPartyAction
        case underPaypalReview
        case appealable
        case resolved
        case other(String)
    }
}

extension PayPal.DisputeInfo {
    public enum DisputeLifeCycleStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case chargeback
        case preArbitration
        case arbitration
        case other(String)
    }
}

extension PayPal.DisputeInfo {
    public enum DisputeChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case alert
        case other(String)
    }
}
