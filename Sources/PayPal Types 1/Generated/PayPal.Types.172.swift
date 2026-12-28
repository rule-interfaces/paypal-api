public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestApiIntegration: Hashable, Sendable, JSON.Coded {
        public var integrationType: PayPal.RestApiIntegration.IntegrationType
        public var integrationMethod: PayPal.RestApiIntegration.IntegrationMethod?
        public var firstPartyDetails: PayPal.FirstPartyDetails?
        public var thirdPartyDetails: PayPal.ThirdPartyDetails?

        public init(
            integrationType: PayPal.RestApiIntegration.IntegrationType,
            integrationMethod: PayPal.RestApiIntegration.IntegrationMethod? = nil,
            firstPartyDetails: PayPal.FirstPartyDetails? = nil,
            thirdPartyDetails: PayPal.ThirdPartyDetails? = nil
        ) {
            self.integrationType = integrationType
            self.integrationMethod = integrationMethod
            self.firstPartyDetails = firstPartyDetails
            self.thirdPartyDetails = thirdPartyDetails
        }
    }
}

extension PayPal.RestApiIntegration.IntegrationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BRAINTREE": .braintree
            case "PAYPAL": .paypal
            case "SDK": .sdk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .braintree: "BRAINTREE"
        case .paypal: "PAYPAL"
        case .sdk: "SDK"
        case .other(let value): value
        }
    }
}

extension PayPal.RestApiIntegration.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIRST_PARTY": .firstParty
            case "THIRD_PARTY": .thirdParty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstParty: "FIRST_PARTY"
        case .thirdParty: "THIRD_PARTY"
        case .other(let value): value
        }
    }
}

extension PayPal.RestApiIntegration {
    public enum IntegrationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case braintree
        case paypal
        case sdk
        case other(String)
    }
}

extension PayPal.RestApiIntegration {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstParty
        case thirdParty
        case other(String)
    }
}
