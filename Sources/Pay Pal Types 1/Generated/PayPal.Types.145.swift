public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTransactionReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var date: String?
        public var network: PayPal.NetworkTransactionReference.Network?
        public var acquirerReferenceNumber: String?

        public init(id: String, date: String? = nil, network: PayPal.NetworkTransactionReference.Network? = nil, acquirerReferenceNumber: String? = nil) {
            self.id = id
            self.date = date
            self.network = network
            self.acquirerReferenceNumber = acquirerReferenceNumber
        }
    }
}

extension PayPal.NetworkTransactionReference.Network {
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

extension PayPal.NetworkTransactionReference {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
