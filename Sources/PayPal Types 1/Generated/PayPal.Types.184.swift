public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInfo: Hashable, Sendable, JSON.Coded {
        public var itemId: String?
        public var itemName: String?
        public var itemDescription: String?
        public var itemQuantity: String?
        public var partnerTransactionId: String?
        public var reason: PayPal.ItemInfo.Reason?
        public var disputeAmount: PayPal.Money?
        public var notes: String?
        public var itemType: PayPal.ItemInfo.ItemType?
        public var productDetails: JSON?
        public var serviceDetails: JSON?
        public var bookingDetails: JSON?
        public var digitalDownloadDetails: JSON?
        public var cancellationDetails: JSON?
        public var agreedRefundDetails: JSON?

        public init(
            itemId: String? = nil,
            itemName: String? = nil,
            itemDescription: String? = nil,
            itemQuantity: String? = nil,
            partnerTransactionId: String? = nil,
            reason: PayPal.ItemInfo.Reason? = nil,
            disputeAmount: PayPal.Money? = nil,
            notes: String? = nil,
            itemType: PayPal.ItemInfo.ItemType? = nil,
            productDetails: JSON? = nil,
            serviceDetails: JSON? = nil,
            bookingDetails: JSON? = nil,
            digitalDownloadDetails: JSON? = nil,
            cancellationDetails: JSON? = nil,
            agreedRefundDetails: JSON? = nil
        ) {
            self.itemId = itemId
            self.itemName = itemName
            self.itemDescription = itemDescription
            self.itemQuantity = itemQuantity
            self.partnerTransactionId = partnerTransactionId
            self.reason = reason
            self.disputeAmount = disputeAmount
            self.notes = notes
            self.itemType = itemType
            self.productDetails = productDetails
            self.serviceDetails = serviceDetails
            self.bookingDetails = bookingDetails
            self.digitalDownloadDetails = digitalDownloadDetails
            self.cancellationDetails = cancellationDetails
            self.agreedRefundDetails = agreedRefundDetails
        }
    }
}

extension PayPal.ItemInfo.Reason {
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

extension PayPal.ItemInfo.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT": .product
            case "SERVICE": .service
            case "BOOKING": .booking
            case "DIGITAL_DOWNLOAD": .digitalDownload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "PRODUCT"
        case .service: "SERVICE"
        case .booking: "BOOKING"
        case .digitalDownload: "DIGITAL_DOWNLOAD"
        case .other(let value): value
        }
    }
}

extension PayPal.ItemInfo {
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

extension PayPal.ItemInfo {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case service
        case booking
        case digitalDownload
        case other(String)
    }
}
