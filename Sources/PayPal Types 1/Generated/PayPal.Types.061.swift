public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var shippingPreference: PayPal.BlikExperienceContext.ShippingPreference?
        public var returnUrl: String?
        public var cancelUrl: String?
        public var consumerIp: String?
        public var consumerUserAgent: String?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            shippingPreference: PayPal.BlikExperienceContext.ShippingPreference? = nil,
            returnUrl: String? = nil,
            cancelUrl: String? = nil,
            consumerIp: String? = nil,
            consumerUserAgent: String? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.shippingPreference = shippingPreference
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.consumerIp = consumerIp
            self.consumerUserAgent = consumerUserAgent
        }
    }
}

extension PayPal.BlikExperienceContext.ShippingPreference {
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

extension PayPal.BlikExperienceContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}
