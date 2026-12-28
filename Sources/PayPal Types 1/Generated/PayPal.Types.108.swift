public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var shippingPreference: PayPal.ExperienceContext.ShippingPreference?
        public var vaultInstruction: PayPal.ExperienceContext.VaultInstruction?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            shippingPreference: PayPal.ExperienceContext.ShippingPreference? = nil,
            vaultInstruction: PayPal.ExperienceContext.VaultInstruction? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.shippingPreference = shippingPreference
            self.vaultInstruction = vaultInstruction
        }
    }
}

extension PayPal.ExperienceContext.ShippingPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET_FROM_FILE": .getFromFile
            case "NO_SHIPPING": .noShipping
            case "SET_PROVIDED_ADDRESS": .setProvidedAddress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getFromFile: "GET_FROM_FILE"
        case .noShipping: "NO_SHIPPING"
        case .setProvidedAddress: "SET_PROVIDED_ADDRESS"
        case .other(let value): value
        }
    }
}

extension PayPal.ExperienceContext.VaultInstruction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON_CREATE_PAYMENT_TOKENS": .onCreatePaymentTokens
            case "ON_PAYER_APPROVAL": .onPayerApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onCreatePaymentTokens: "ON_CREATE_PAYMENT_TOKENS"
        case .onPayerApproval: "ON_PAYER_APPROVAL"
        case .other(let value): value
        }
    }
}

extension PayPal.ExperienceContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.ExperienceContext {
    public enum VaultInstruction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onCreatePaymentTokens
        case onPayerApproval
        case other(String)
    }
}
