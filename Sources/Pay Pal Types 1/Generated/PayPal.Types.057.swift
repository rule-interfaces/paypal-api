public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTokenRequest: Hashable, Sendable, JSON.Coded {
        public var number: String
        public var expiry: String
        public var cryptogram: String?
        public var eciFlag: PayPal.NetworkTokenRequest.EciFlag?
        public var tokenRequestorId: String?

        public init(number: String, expiry: String, cryptogram: String? = nil, eciFlag: PayPal.NetworkTokenRequest.EciFlag? = nil, tokenRequestorId: String? = nil) {
            self.number = number
            self.expiry = expiry
            self.cryptogram = cryptogram
            self.eciFlag = eciFlag
            self.tokenRequestorId = tokenRequestorId
        }
    }
}

extension PayPal.NetworkTokenRequest.EciFlag {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MASTERCARD_NON_3D_SECURE_TRANSACTION": .mastercardNon3DSecureTransaction
            case "MASTERCARD_ATTEMPTED_AUTHENTICATION_TRANSACTION": .mastercardAttemptedAuthenticationTransaction
            case "MASTERCARD_FULLY_AUTHENTICATED_TRANSACTION": .mastercardFullyAuthenticatedTransaction
            case "FULLY_AUTHENTICATED_TRANSACTION": .fullyAuthenticatedTransaction
            case "ATTEMPTED_AUTHENTICATION_TRANSACTION": .attemptedAuthenticationTransaction
            case "NON_3D_SECURE_TRANSACTION": .non3DSecureTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mastercardNon3DSecureTransaction: "MASTERCARD_NON_3D_SECURE_TRANSACTION"
        case .mastercardAttemptedAuthenticationTransaction: "MASTERCARD_ATTEMPTED_AUTHENTICATION_TRANSACTION"
        case .mastercardFullyAuthenticatedTransaction: "MASTERCARD_FULLY_AUTHENTICATED_TRANSACTION"
        case .fullyAuthenticatedTransaction: "FULLY_AUTHENTICATED_TRANSACTION"
        case .attemptedAuthenticationTransaction: "ATTEMPTED_AUTHENTICATION_TRANSACTION"
        case .non3DSecureTransaction: "NON_3D_SECURE_TRANSACTION"
        case .other(let value): value
        }
    }
}

extension PayPal.NetworkTokenRequest {
    public enum EciFlag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mastercardNon3DSecureTransaction
        case mastercardAttemptedAuthenticationTransaction
        case mastercardFullyAuthenticatedTransaction
        case fullyAuthenticatedTransaction
        case attemptedAuthenticationTransaction
        case non3DSecureTransaction
        case other(String)
    }
}
