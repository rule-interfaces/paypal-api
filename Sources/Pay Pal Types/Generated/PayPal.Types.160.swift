import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardResponseWithBillingAddress: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var lastDigits: String?
        public var brand: PayPal.CardResponseWithBillingAddress.Brand?
        public var availableNetworks: [PayPal.CardResponseWithBillingAddress.AvailableNetworks]?
        public var type: PayPal.CardResponseWithBillingAddress.TypeValue?
        public var authenticationResult: PayPal.AuthenticationResponse?
        public var attributes: PayPal.SubscriptionCardAttributesResponse?
        public var fromRequest: PayPal.CardFromRequest?
        public var expiry: String?
        public var binDetails: PayPal.VaultBinDetails?
        public var billingAddress: PayPal.CardResponseWithBillingAddress.BillingAddress?
        public var currencyCode: String?

        public init(
            name: String? = nil,
            lastDigits: String? = nil,
            brand: PayPal.CardResponseWithBillingAddress.Brand? = nil,
            availableNetworks: [PayPal.CardResponseWithBillingAddress.AvailableNetworks]? = nil,
            type: PayPal.CardResponseWithBillingAddress.TypeValue? = nil,
            authenticationResult: PayPal.AuthenticationResponse? = nil,
            attributes: PayPal.SubscriptionCardAttributesResponse? = nil,
            fromRequest: PayPal.CardFromRequest? = nil,
            expiry: String? = nil,
            binDetails: PayPal.VaultBinDetails? = nil,
            billingAddress: PayPal.CardResponseWithBillingAddress.BillingAddress? = nil,
            currencyCode: String? = nil
        ) {
            self.name = name
            self.lastDigits = lastDigits
            self.brand = brand
            self.availableNetworks = availableNetworks
            self.type = type
            self.authenticationResult = authenticationResult
            self.attributes = attributes
            self.fromRequest = fromRequest
            self.expiry = expiry
            self.binDetails = binDetails
            self.billingAddress = billingAddress
            self.currencyCode = currencyCode
        }
    }
}

extension PayPal.CardResponseWithBillingAddress.Brand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISA": .visa
            case "MASTERCARD": .mastercard
            case "DISCOVER": .discover
            case "AMEX": .amex
            case "SOLO": .solo
            case "JCB": .jcb
            case "STAR": .star
            case "DELTA": .delta
            case "SWITCH": .`switch`
            case "MAESTRO": .maestro
            case "CB_NATIONALE": .cbNationale
            case "CONFIGOGA": .configoga
            case "CONFIDIS": .confidis
            case "ELECTRON": .electron
            case "CETELEM": .cetelem
            case "CHINA_UNION_PAY": .chinaUnionPay
            case "DINERS": .diners
            case "ELO": .elo
            case "HIPER": .hiper
            case "HIPERCARD": .hipercard
            case "RUPAY": .rupay
            case "GE": .ge
            case "SYNCHRONY": .synchrony
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visa: "VISA"
        case .mastercard: "MASTERCARD"
        case .discover: "DISCOVER"
        case .amex: "AMEX"
        case .solo: "SOLO"
        case .jcb: "JCB"
        case .star: "STAR"
        case .delta: "DELTA"
        case .`switch`: "SWITCH"
        case .maestro: "MAESTRO"
        case .cbNationale: "CB_NATIONALE"
        case .configoga: "CONFIGOGA"
        case .confidis: "CONFIDIS"
        case .electron: "ELECTRON"
        case .cetelem: "CETELEM"
        case .chinaUnionPay: "CHINA_UNION_PAY"
        case .diners: "DINERS"
        case .elo: "ELO"
        case .hiper: "HIPER"
        case .hipercard: "HIPERCARD"
        case .rupay: "RUPAY"
        case .ge: "GE"
        case .synchrony: "SYNCHRONY"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.CardResponseWithBillingAddress.AvailableNetworks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISA": .visa
            case "MASTERCARD": .mastercard
            case "DISCOVER": .discover
            case "AMEX": .amex
            case "SOLO": .solo
            case "JCB": .jcb
            case "STAR": .star
            case "DELTA": .delta
            case "SWITCH": .`switch`
            case "MAESTRO": .maestro
            case "CB_NATIONALE": .cbNationale
            case "CONFIGOGA": .configoga
            case "CONFIDIS": .confidis
            case "ELECTRON": .electron
            case "CETELEM": .cetelem
            case "CHINA_UNION_PAY": .chinaUnionPay
            case "DINERS": .diners
            case "ELO": .elo
            case "HIPER": .hiper
            case "HIPERCARD": .hipercard
            case "RUPAY": .rupay
            case "GE": .ge
            case "SYNCHRONY": .synchrony
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visa: "VISA"
        case .mastercard: "MASTERCARD"
        case .discover: "DISCOVER"
        case .amex: "AMEX"
        case .solo: "SOLO"
        case .jcb: "JCB"
        case .star: "STAR"
        case .delta: "DELTA"
        case .`switch`: "SWITCH"
        case .maestro: "MAESTRO"
        case .cbNationale: "CB_NATIONALE"
        case .configoga: "CONFIGOGA"
        case .confidis: "CONFIDIS"
        case .electron: "ELECTRON"
        case .cetelem: "CETELEM"
        case .chinaUnionPay: "CHINA_UNION_PAY"
        case .diners: "DINERS"
        case .elo: "ELO"
        case .hiper: "HIPER"
        case .hipercard: "HIPERCARD"
        case .rupay: "RUPAY"
        case .ge: "GE"
        case .synchrony: "SYNCHRONY"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.CardResponseWithBillingAddress.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            case "PREPAID": .prepaid
            case "STORE": .store
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .prepaid: "PREPAID"
        case .store: "STORE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.CardResponseWithBillingAddress {
    public enum Brand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visa
        case mastercard
        case discover
        case amex
        case solo
        case jcb
        case star
        case delta
        case `switch`
        case maestro
        case cbNationale
        case configoga
        case confidis
        case electron
        case cetelem
        case chinaUnionPay
        case diners
        case elo
        case hiper
        case hipercard
        case rupay
        case ge
        case synchrony
        case unknown
        case other(String)
    }
}

extension PayPal.CardResponseWithBillingAddress {
    public enum AvailableNetworks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visa
        case mastercard
        case discover
        case amex
        case solo
        case jcb
        case star
        case delta
        case `switch`
        case maestro
        case cbNationale
        case configoga
        case confidis
        case electron
        case cetelem
        case chinaUnionPay
        case diners
        case elo
        case hiper
        case hipercard
        case rupay
        case ge
        case synchrony
        case unknown
        case other(String)
    }
}

extension PayPal.CardResponseWithBillingAddress {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case store
        case unknown
        case other(String)
    }
}

extension PayPal.CardResponseWithBillingAddress {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        @Named("admin_area_2")
        public var adminArea2: String?
        @Named("admin_area_1")
        public var adminArea1: String?
        public var postalCode: String?

        public init(countryCode: String, addressLine1: String? = nil, addressLine2: String? = nil, adminArea2: String? = nil, adminArea1: String? = nil, postalCode: String? = nil) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
        }
    }
}
