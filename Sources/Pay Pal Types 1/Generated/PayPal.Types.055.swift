public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crypto: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var name: PayPal.CryptoAccountHolderName?
        public var experienceContext: PayPal.Crypto.ExperienceContext?

        public init(countryCode: String? = nil, name: PayPal.CryptoAccountHolderName? = nil, experienceContext: PayPal.Crypto.ExperienceContext? = nil) {
            self.countryCode = countryCode
            self.name = name
            self.experienceContext = experienceContext
        }
    }
}

extension PayPal.Crypto.ExperienceContext.ShippingPreference {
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

extension PayPal.Crypto.ExperienceContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.Crypto {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var shippingPreference: PayPal.Crypto.ExperienceContext.ShippingPreference?
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            shippingPreference: PayPal.Crypto.ExperienceContext.ShippingPreference? = nil,
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.shippingPreference = shippingPreference
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
        }
    }
}
