public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoWalletExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var shippingPreference: PayPal.VenmoWalletExperienceContext.ShippingPreference?
        public var orderUpdateCallbackConfig: PayPal.CallbackConfiguration?
        public var userAction: PayPal.VenmoWalletExperienceContext.UserAction?

        public init(
            brandName: String? = nil,
            shippingPreference: PayPal.VenmoWalletExperienceContext.ShippingPreference? = nil,
            orderUpdateCallbackConfig: PayPal.CallbackConfiguration? = nil,
            userAction: PayPal.VenmoWalletExperienceContext.UserAction? = nil
        ) {
            self.brandName = brandName
            self.shippingPreference = shippingPreference
            self.orderUpdateCallbackConfig = orderUpdateCallbackConfig
            self.userAction = userAction
        }
    }
}

extension PayPal.VenmoWalletExperienceContext.ShippingPreference {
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

extension PayPal.VenmoWalletExperienceContext.UserAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINUE": .`continue`
            case "PAY_NOW": .payNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "CONTINUE"
        case .payNow: "PAY_NOW"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoWalletExperienceContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.VenmoWalletExperienceContext {
    public enum UserAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case payNow
        case other(String)
    }
}
