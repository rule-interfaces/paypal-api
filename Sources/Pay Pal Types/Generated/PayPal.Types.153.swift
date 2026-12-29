public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationWithAdditionalData: Hashable, Sendable, JSON.Coded {
        public var status: PayPal.AuthorizationWithAdditionalData.Status?
        public var statusDetails: PayPal.AuthorizationStatusDetails?
        public var id: String?
        public var amount: PayPal.AmountWithBreakdown?
        public var invoiceId: String?
        public var customId: String?
        public var networkTransactionReference: PayPal.NetworkTransaction?
        public var sellerProtection: PayPal.SellerProtection?
        public var expirationTime: String?
        public var links: [PayPal.RequestLink]?
        public var createTime: String?
        public var updateTime: String?
        public var processorResponse: PayPal.ProcessorResponse?

        @inline(never)
        public init(
            status: PayPal.AuthorizationWithAdditionalData.Status? = nil,
            statusDetails: PayPal.AuthorizationStatusDetails? = nil,
            id: String? = nil,
            amount: PayPal.AmountWithBreakdown? = nil,
            invoiceId: String? = nil,
            customId: String? = nil,
            networkTransactionReference: PayPal.NetworkTransaction? = nil,
            sellerProtection: PayPal.SellerProtection? = nil,
            expirationTime: String? = nil,
            links: [PayPal.RequestLink]? = nil,
            createTime: String? = nil,
            updateTime: String? = nil,
            processorResponse: PayPal.ProcessorResponse? = nil
        ) {
            self.status = status
            self.statusDetails = statusDetails
            self.id = id
            self.amount = amount
            self.invoiceId = invoiceId
            self.customId = customId
            self.networkTransactionReference = networkTransactionReference
            self.sellerProtection = sellerProtection
            self.expirationTime = expirationTime
            self.links = links
            self.createTime = createTime
            self.updateTime = updateTime
            self.processorResponse = processorResponse
        }
    }
}

extension PayPal.AuthorizationWithAdditionalData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "CAPTURED": .captured
            case "DENIED": .denied
            case "PARTIALLY_CAPTURED": .partiallyCaptured
            case "VOIDED": .voided
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .captured: "CAPTURED"
        case .denied: "DENIED"
        case .partiallyCaptured: "PARTIALLY_CAPTURED"
        case .voided: "VOIDED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension PayPal.AuthorizationWithAdditionalData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case captured
        case denied
        case partiallyCaptured
        case voided
        case pending
        case other(String)
    }
}
