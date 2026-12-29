public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispute: Hashable, Sendable, JSON.Coded {
        public var disputeId: String?
        public var createTime: String?
        public var updateTime: String?
        public var disputedTransactions: [PayPal.TransactionInfo]?
        public var reason: PayPal.Dispute.Reason?
        public var status: PayPal.Dispute.Status?
        public var disputeAmount: PayPal.Money?
        public var disputeAsset: PayPal.Cryptocurrency?
        public var feePolicy: JSON?
        public var externalReasonCode: String?
        public var disputeOutcome: PayPal.DisputeOutcome?
        public var adjudications: [PayPal.Adjudication]?
        public var moneyMovements: [PayPal.MoneyMovement]?
        public var fundMovements: [PayPal.FundMovement]?
        public var disputeLifeCycleStage: PayPal.Dispute.DisputeLifeCycleStage?
        public var disputeChannel: PayPal.Dispute.DisputeChannel?
        public var messages: [PayPal.Message]?
        public var extensions: PayPal.Extensions?
        public var evidences: [PayPal.Evidence]?
        public var buyerResponseDueDate: String?
        public var sellerResponseDueDate: String?
        public var offer: PayPal.Offer?
        public var refundDetails: PayPal.RefundDetails?
        public var communicationDetails: PayPal.CommunicationDetails?
        public var supportingInfo: [PayPal.SupportingInfo]?
        public var allowedResponseOptions: PayPal.AllowedResponseOptions?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            disputeId: String? = nil,
            createTime: String? = nil,
            updateTime: String? = nil,
            disputedTransactions: [PayPal.TransactionInfo]? = nil,
            reason: PayPal.Dispute.Reason? = nil,
            status: PayPal.Dispute.Status? = nil,
            disputeAmount: PayPal.Money? = nil,
            disputeAsset: PayPal.Cryptocurrency? = nil,
            feePolicy: JSON? = nil,
            externalReasonCode: String? = nil,
            disputeOutcome: PayPal.DisputeOutcome? = nil,
            adjudications: [PayPal.Adjudication]? = nil,
            moneyMovements: [PayPal.MoneyMovement]? = nil,
            fundMovements: [PayPal.FundMovement]? = nil,
            disputeLifeCycleStage: PayPal.Dispute.DisputeLifeCycleStage? = nil,
            disputeChannel: PayPal.Dispute.DisputeChannel? = nil,
            messages: [PayPal.Message]? = nil,
            extensions: PayPal.Extensions? = nil,
            evidences: [PayPal.Evidence]? = nil,
            buyerResponseDueDate: String? = nil,
            sellerResponseDueDate: String? = nil,
            offer: PayPal.Offer? = nil,
            refundDetails: PayPal.RefundDetails? = nil,
            communicationDetails: PayPal.CommunicationDetails? = nil,
            supportingInfo: [PayPal.SupportingInfo]? = nil,
            allowedResponseOptions: PayPal.AllowedResponseOptions? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.disputeId = disputeId
            self.createTime = createTime
            self.updateTime = updateTime
            self.disputedTransactions = disputedTransactions
            self.reason = reason
            self.status = status
            self.disputeAmount = disputeAmount
            self.disputeAsset = disputeAsset
            self.feePolicy = feePolicy
            self.externalReasonCode = externalReasonCode
            self.disputeOutcome = disputeOutcome
            self.adjudications = adjudications
            self.moneyMovements = moneyMovements
            self.fundMovements = fundMovements
            self.disputeLifeCycleStage = disputeLifeCycleStage
            self.disputeChannel = disputeChannel
            self.messages = messages
            self.extensions = extensions
            self.evidences = evidences
            self.buyerResponseDueDate = buyerResponseDueDate
            self.sellerResponseDueDate = sellerResponseDueDate
            self.offer = offer
            self.refundDetails = refundDetails
            self.communicationDetails = communicationDetails
            self.supportingInfo = supportingInfo
            self.allowedResponseOptions = allowedResponseOptions
            self.links = links
        }
    }
}

extension PayPal.Dispute.Reason {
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

extension PayPal.Dispute.Status {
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

extension PayPal.Dispute.DisputeLifeCycleStage {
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

extension PayPal.Dispute.DisputeChannel {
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

extension PayPal.Dispute {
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

extension PayPal.Dispute {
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

extension PayPal.Dispute {
    public enum DisputeLifeCycleStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case chargeback
        case preArbitration
        case arbitration
        case other(String)
    }
}

extension PayPal.Dispute {
    public enum DisputeChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case alert
        case other(String)
    }
}
