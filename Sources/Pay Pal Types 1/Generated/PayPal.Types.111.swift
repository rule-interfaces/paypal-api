public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultThreeDSecureAuthentication: Hashable, Sendable, JSON.Coded {
        public var authenticationStatus: PayPal.VaultThreeDSecureAuthentication.AuthenticationStatus?
        public var enrollmentStatus: PayPal.VaultThreeDSecureAuthentication.EnrollmentStatus?
        public var authenticationId: String?

        public init(
            authenticationStatus: PayPal.VaultThreeDSecureAuthentication.AuthenticationStatus? = nil,
            enrollmentStatus: PayPal.VaultThreeDSecureAuthentication.EnrollmentStatus? = nil,
            authenticationId: String? = nil
        ) {
            self.authenticationStatus = authenticationStatus
            self.enrollmentStatus = enrollmentStatus
            self.authenticationId = authenticationId
        }
    }
}

extension PayPal.VaultThreeDSecureAuthentication.AuthenticationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Y": .y
            case "N": .n
            case "U": .u
            case "A": .a
            case "C": .c
            case "R": .r
            case "D": .d
            case "I": .i
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .y: "Y"
        case .n: "N"
        case .u: "U"
        case .a: "A"
        case .c: "C"
        case .r: "R"
        case .d: "D"
        case .i: "I"
        case .other(let value): value
        }
    }
}

extension PayPal.VaultThreeDSecureAuthentication.EnrollmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Y": .y
            case "N": .n
            case "U": .u
            case "B": .b
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .y: "Y"
        case .n: "N"
        case .u: "U"
        case .b: "B"
        case .other(let value): value
        }
    }
}

extension PayPal.VaultThreeDSecureAuthentication {
    public enum AuthenticationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case y
        case n
        case u
        case a
        case c
        case r
        case d
        case i
        case other(String)
    }
}

extension PayPal.VaultThreeDSecureAuthentication {
    public enum EnrollmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case y
        case n
        case u
        case b
        case other(String)
    }
}
