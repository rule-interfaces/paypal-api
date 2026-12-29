public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var lastDigits: String?
        public var brand: PayPal.CardResponse.Brand?
        public var availableNetworks: [PayPal.CardResponse.AvailableNetworks]?
        public var type: PayPal.CardResponse.TypeValue?
        public var authenticationResult: PayPal.AuthenticationResponse?
        public var attributes: PayPal.CardAttributesResponse?
        public var fromRequest: PayPal.CardFromRequest?
        public var expiry: String?
        public var binDetails: PayPal.BinDetails?
        public var storedCredential: PayPal.CardStoredCredential?

        @inline(never)
        public init(
            name: String? = nil,
            lastDigits: String? = nil,
            brand: PayPal.CardResponse.Brand? = nil,
            availableNetworks: [PayPal.CardResponse.AvailableNetworks]? = nil,
            type: PayPal.CardResponse.TypeValue? = nil,
            authenticationResult: PayPal.AuthenticationResponse? = nil,
            attributes: PayPal.CardAttributesResponse? = nil,
            fromRequest: PayPal.CardFromRequest? = nil,
            expiry: String? = nil,
            binDetails: PayPal.BinDetails? = nil,
            storedCredential: PayPal.CardStoredCredential? = nil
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
            self.storedCredential = storedCredential
        }
    }
}

extension PayPal.CardResponse.Brand {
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
            case "CARTE_BANCAIRE": .carteBancaire
            case "STAR_ACCESS": .starAccess
            case "PULSE": .pulse
            case "NYCE": .nyce
            case "ACCEL": .accel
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
        case .carteBancaire: "CARTE_BANCAIRE"
        case .starAccess: "STAR_ACCESS"
        case .pulse: "PULSE"
        case .nyce: "NYCE"
        case .accel: "ACCEL"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.CardResponse.AvailableNetworks {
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
            case "CARTE_BANCAIRE": .carteBancaire
            case "STAR_ACCESS": .starAccess
            case "PULSE": .pulse
            case "NYCE": .nyce
            case "ACCEL": .accel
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
        case .carteBancaire: "CARTE_BANCAIRE"
        case .starAccess: "STAR_ACCESS"
        case .pulse: "PULSE"
        case .nyce: "NYCE"
        case .accel: "ACCEL"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.CardResponse.TypeValue {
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

extension PayPal.CardResponse {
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
        case carteBancaire
        case starAccess
        case pulse
        case nyce
        case accel
        case unknown
        case other(String)
    }
}

extension PayPal.CardResponse {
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
        case eftpos
        case carteBancaire
        case starAccess
        case pulse
        case nyce
        case accel
        case unknown
        case other(String)
    }
}

extension PayPal.CardResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case store
        case unknown
        case other(String)
    }
}
