import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCardResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var lastDigits: String?
        public var brand: PayPal.VaultCardResponse.Brand?
        public var expiry: String?
        public var billingAddress: PayPal.VaultCardResponse.BillingAddress?
        public var verificationStatus: PayPal.VaultCardResponse.VerificationStatus?
        public var verification: PayPal.CardVerificationDetails?
        public var networkTransactionReference: PayPal.NetworkTransactionReferenceResponse?
        public var authenticationResult: PayPal.VaultCardResponse.AuthenticationResult?
        public var binDetails: PayPal.VaultBinDetails?
        public var type: PayPal.VaultCardResponse.TypeValue?
        public var networkToken: JSON?

        @inline(never)
        public init(
            name: String? = nil,
            lastDigits: String? = nil,
            brand: PayPal.VaultCardResponse.Brand? = nil,
            expiry: String? = nil,
            billingAddress: PayPal.VaultCardResponse.BillingAddress? = nil,
            verificationStatus: PayPal.VaultCardResponse.VerificationStatus? = nil,
            verification: PayPal.CardVerificationDetails? = nil,
            networkTransactionReference: PayPal.NetworkTransactionReferenceResponse? = nil,
            authenticationResult: PayPal.VaultCardResponse.AuthenticationResult? = nil,
            binDetails: PayPal.VaultBinDetails? = nil,
            type: PayPal.VaultCardResponse.TypeValue? = nil,
            networkToken: JSON? = nil
        ) {
            self.name = name
            self.lastDigits = lastDigits
            self.brand = brand
            self.expiry = expiry
            self.billingAddress = billingAddress
            self.verificationStatus = verificationStatus
            self.verification = verification
            self.networkTransactionReference = networkTransactionReference
            self.authenticationResult = authenticationResult
            self.binDetails = binDetails
            self.type = type
            self.networkToken = networkToken
        }
    }
}

extension PayPal.VaultCardResponse.Brand {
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
            case "EFTPOS": .eftpos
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
        case .eftpos: "EFTPOS"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.VaultCardResponse.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFIED": .verified
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "VERIFIED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension PayPal.VaultCardResponse.TypeValue {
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

extension PayPal.VaultCardResponse {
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
        case eftpos
        case unknown
        case other(String)
    }
}

extension PayPal.VaultCardResponse {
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
        public var id: String?

        public init(countryCode: String, addressLine1: String? = nil, addressLine2: String? = nil, adminArea2: String? = nil, adminArea1: String? = nil, postalCode: String? = nil, id: String? = nil) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
            self.id = id
        }
    }
}

extension PayPal.VaultCardResponse {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case failed
        case other(String)
    }
}

extension PayPal.VaultCardResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationResult: Hashable, Sendable, JSON.Coded {
        public var threeDSecure: PayPal.VaultThreeDSecureAuthentication?

        public init(threeDSecure: PayPal.VaultThreeDSecureAuthentication? = nil) {
            self.threeDSecure = threeDSecure
        }
    }
}

extension PayPal.VaultCardResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case store
        case unknown
        case other(String)
    }
}
