public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardVerificationDetails: Hashable, Sendable, JSON.Coded {
        public var networkTransactionId: String?
        public var date: String?
        public var network: PayPal.CardVerificationDetails.Network?
        public var time: String?
        public var amount: PayPal.Money?
        public var processorResponse: PayPal.CardVerificationDetails.ProcessorResponse?
        public var threeDSecure: JSON?

        public init(
            networkTransactionId: String? = nil,
            date: String? = nil,
            network: PayPal.CardVerificationDetails.Network? = nil,
            time: String? = nil,
            amount: PayPal.Money? = nil,
            processorResponse: PayPal.CardVerificationDetails.ProcessorResponse? = nil,
            threeDSecure: JSON? = nil
        ) {
            self.networkTransactionId = networkTransactionId
            self.date = date
            self.network = network
            self.time = time
            self.amount = amount
            self.processorResponse = processorResponse
            self.threeDSecure = threeDSecure
        }
    }
}

extension PayPal.CardVerificationDetails.Network {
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

extension PayPal.CardVerificationDetails.ProcessorResponse.AvsCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            case "D": .d
            case "E": .e
            case "F": .f
            case "G": .g
            case "I": .i
            case "M": .m
            case "N": .n
            case "P": .p
            case "R": .r
            case "S": .s
            case "U": .u
            case "W": .w
            case "X": .x
            case "Y": .y
            case "Z": .z
            case "Null": .null
            case "0": ._0
            case "1": ._1
            case "2": ._2
            case "3": ._3
            case "4": ._4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .d: "D"
        case .e: "E"
        case .f: "F"
        case .g: "G"
        case .i: "I"
        case .m: "M"
        case .n: "N"
        case .p: "P"
        case .r: "R"
        case .s: "S"
        case .u: "U"
        case .w: "W"
        case .x: "X"
        case .y: "Y"
        case .z: "Z"
        case .null: "Null"
        case ._0: "0"
        case ._1: "1"
        case ._2: "2"
        case ._3: "3"
        case ._4: "4"
        case .other(let value): value
        }
    }
}

extension PayPal.CardVerificationDetails.ProcessorResponse.CvvCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "E": .e
            case "I": .i
            case "M": .m
            case "N": .n
            case "P": .p
            case "S": .s
            case "U": .u
            case "X": .x
            case "All others": .allOthers
            case "0": ._0
            case "1": ._1
            case "2": ._2
            case "3": ._3
            case "4": ._4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e: "E"
        case .i: "I"
        case .m: "M"
        case .n: "N"
        case .p: "P"
        case .s: "S"
        case .u: "U"
        case .x: "X"
        case .allOthers: "All others"
        case ._0: "0"
        case ._1: "1"
        case ._2: "2"
        case ._3: "3"
        case ._4: "4"
        case .other(let value): value
        }
    }
}

extension PayPal.CardVerificationDetails.ProcessorResponse {
    public enum AvsCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case d
        case e
        case f
        case g
        case i
        case m
        case n
        case p
        case r
        case s
        case u
        case w
        case x
        case y
        case z
        case null
        case _0
        case _1
        case _2
        case _3
        case _4
        case other(String)
    }
}

extension PayPal.CardVerificationDetails.ProcessorResponse {
    public enum CvvCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e
        case i
        case m
        case n
        case p
        case s
        case u
        case x
        case allOthers
        case _0
        case _1
        case _2
        case _3
        case _4
        case other(String)
    }
}

extension PayPal.CardVerificationDetails {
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
        case unknown
        case other(String)
    }
}

extension PayPal.CardVerificationDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessorResponse: Hashable, Sendable, JSON.Coded {
        public var avsCode: PayPal.CardVerificationDetails.ProcessorResponse.AvsCode?
        public var cvvCode: PayPal.CardVerificationDetails.ProcessorResponse.CvvCode?

        public init(avsCode: PayPal.CardVerificationDetails.ProcessorResponse.AvsCode? = nil, cvvCode: PayPal.CardVerificationDetails.ProcessorResponse.CvvCode? = nil) {
            self.avsCode = avsCode
            self.cvvCode = cvvCode
        }
    }
}
