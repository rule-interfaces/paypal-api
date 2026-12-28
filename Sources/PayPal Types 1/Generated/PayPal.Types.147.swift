public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationResponse: Hashable, Sendable, JSON.Coded {
        public var liabilityShift: PayPal.AuthenticationResponse.LiabilityShift?
        public var threeDSecure: PayPal.ThreeDSecureAuthenticationResponse?

        public init(liabilityShift: PayPal.AuthenticationResponse.LiabilityShift? = nil, threeDSecure: PayPal.ThreeDSecureAuthenticationResponse? = nil) {
            self.liabilityShift = liabilityShift
            self.threeDSecure = threeDSecure
        }
    }
}

extension PayPal.AuthenticationResponse.LiabilityShift {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO": .no
            case "POSSIBLE": .possible
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "NO"
        case .possible: "POSSIBLE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.AuthenticationResponse {
    public enum LiabilityShift: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case possible
        case unknown
        case other(String)
    }
}
