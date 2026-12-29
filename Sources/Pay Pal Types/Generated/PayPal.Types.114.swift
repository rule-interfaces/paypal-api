public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Extensions: Hashable, Sendable, JSON.Coded {
        public var merchantContacted: Bool?
        public var merchantContactedOutcome: PayPal.Extensions.MerchantContactedOutcome?
        public var merchantContactedTime: String?
        public var merchantContactedMode: PayPal.Extensions.MerchantContactedMode?
        public var buyerContactedTime: String?
        public var buyerContactedChannel: String?
        public var billingDisputeProperties: PayPal.BillingDisputesProperties?
        public var merchandizeDisputeProperties: PayPal.MerchandizeDisputeProperties?
        public var reportedSource: PayPal.Extensions.ReportedSource?

        @inline(never)
        public init(
            merchantContacted: Bool? = nil,
            merchantContactedOutcome: PayPal.Extensions.MerchantContactedOutcome? = nil,
            merchantContactedTime: String? = nil,
            merchantContactedMode: PayPal.Extensions.MerchantContactedMode? = nil,
            buyerContactedTime: String? = nil,
            buyerContactedChannel: String? = nil,
            billingDisputeProperties: PayPal.BillingDisputesProperties? = nil,
            merchandizeDisputeProperties: PayPal.MerchandizeDisputeProperties? = nil,
            reportedSource: PayPal.Extensions.ReportedSource? = nil
        ) {
            self.merchantContacted = merchantContacted
            self.merchantContactedOutcome = merchantContactedOutcome
            self.merchantContactedTime = merchantContactedTime
            self.merchantContactedMode = merchantContactedMode
            self.buyerContactedTime = buyerContactedTime
            self.buyerContactedChannel = buyerContactedChannel
            self.billingDisputeProperties = billingDisputeProperties
            self.merchandizeDisputeProperties = merchandizeDisputeProperties
            self.reportedSource = reportedSource
        }
    }
}

extension PayPal.Extensions.MerchantContactedOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_RESPONSE": .noResponse
            case "FIXED": .fixed
            case "NOT_FIXED": .notFixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noResponse: "NO_RESPONSE"
        case .fixed: "FIXED"
        case .notFixed: "NOT_FIXED"
        case .other(let value): value
        }
    }
}

extension PayPal.Extensions.MerchantContactedMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEBSITE": .website
            case "PHONE": .phone
            case "EMAIL": .email
            case "WRITTEN": .written
            case "IN_PERSON": .inPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .website: "WEBSITE"
        case .phone: "PHONE"
        case .email: "EMAIL"
        case .written: "WRITTEN"
        case .inPerson: "IN_PERSON"
        case .other(let value): value
        }
    }
}

extension PayPal.Extensions.ReportedSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "WEB": .web
            case "CHAT": .chat
            case "IVR": .ivr
            case "PHONE": .phone
            case "MOBILE_APP": .mobileApp
            case "MOBILE_WEB": .mobileWeb
            case "API": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .web: "WEB"
        case .chat: "CHAT"
        case .ivr: "IVR"
        case .phone: "PHONE"
        case .mobileApp: "MOBILE_APP"
        case .mobileWeb: "MOBILE_WEB"
        case .api: "API"
        case .other(let value): value
        }
    }
}

extension PayPal.Extensions {
    public enum MerchantContactedOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noResponse
        case fixed
        case notFixed
        case other(String)
    }
}

extension PayPal.Extensions {
    public enum MerchantContactedMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case website
        case phone
        case email
        case written
        case inPerson
        case other(String)
    }
}

extension PayPal.Extensions {
    public enum ReportedSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case web
        case chat
        case ivr
        case phone
        case mobileApp
        case mobileWeb
        case api
        case other(String)
    }
}
