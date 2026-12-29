public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderApplicationContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var landingPage: PayPal.OrderApplicationContext.LandingPage?
        public var shippingPreference: PayPal.OrderApplicationContext.ShippingPreference?
        public var userAction: PayPal.OrderApplicationContext.UserAction?
        public var paymentMethod: PayPal.PaymentMethod?
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var storedPaymentSource: PayPal.StoredPaymentSource?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            landingPage: PayPal.OrderApplicationContext.LandingPage? = nil,
            shippingPreference: PayPal.OrderApplicationContext.ShippingPreference? = nil,
            userAction: PayPal.OrderApplicationContext.UserAction? = nil,
            paymentMethod: PayPal.PaymentMethod? = nil,
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            storedPaymentSource: PayPal.StoredPaymentSource? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.landingPage = landingPage
            self.shippingPreference = shippingPreference
            self.userAction = userAction
            self.paymentMethod = paymentMethod
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.storedPaymentSource = storedPaymentSource
        }
    }
}

extension PayPal.OrderApplicationContext.LandingPage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOGIN": .login
            case "BILLING": .billing
            case "NO_PREFERENCE": .noPreference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .login: "LOGIN"
        case .billing: "BILLING"
        case .noPreference: "NO_PREFERENCE"
        case .other(let value): value
        }
    }
}

extension PayPal.OrderApplicationContext.ShippingPreference {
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

extension PayPal.OrderApplicationContext.UserAction {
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

extension PayPal.OrderApplicationContext {
    public enum LandingPage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case billing
        case noPreference
        case other(String)
    }
}

extension PayPal.OrderApplicationContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.OrderApplicationContext {
    public enum UserAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case payNow
        case other(String)
    }
}
