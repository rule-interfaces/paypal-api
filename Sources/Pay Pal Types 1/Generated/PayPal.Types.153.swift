public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardVerification: Hashable, Sendable, JSON.Coded {
        public var method: PayPal.CardVerification.Method?

        public init(method: PayPal.CardVerification.Method? = nil) {
            self.method = method
        }
    }
}

extension PayPal.CardVerification.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCA_ALWAYS": .scaAlways
            case "SCA_WHEN_REQUIRED": .scaWhenRequired
            case "3D_SECURE": ._3DSecure
            case "AVS_CVV": .avsCvv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scaAlways: "SCA_ALWAYS"
        case .scaWhenRequired: "SCA_WHEN_REQUIRED"
        case ._3DSecure: "3D_SECURE"
        case .avsCvv: "AVS_CVV"
        case .other(let value): value
        }
    }
}

extension PayPal.CardVerification {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scaAlways
        case scaWhenRequired
        case _3DSecure
        case avsCvv
        case other(String)
    }
}
