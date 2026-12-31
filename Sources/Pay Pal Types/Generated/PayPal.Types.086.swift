public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var shippingPreference: PayPal.PaypalWalletExperienceContext.ShippingPreference?
        public var contactPreference: PayPal.PaypalWalletExperienceContext.ContactPreference?
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var appSwitchContext: PayPal.AppSwitchContext?
        public var landingPage: PayPal.PaypalWalletExperienceContext.LandingPage?
        public var userAction: PayPal.PaypalWalletExperienceContext.UserAction?
        public var paymentMethodPreference: PayPal.PaypalWalletExperienceContext.PaymentMethodPreference?
        public var orderUpdateCallbackConfig: PayPal.CallbackConfiguration?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            shippingPreference: PayPal.PaypalWalletExperienceContext.ShippingPreference? = nil,
            contactPreference: PayPal.PaypalWalletExperienceContext.ContactPreference? = nil,
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            appSwitchContext: PayPal.AppSwitchContext? = nil,
            landingPage: PayPal.PaypalWalletExperienceContext.LandingPage? = nil,
            userAction: PayPal.PaypalWalletExperienceContext.UserAction? = nil,
            paymentMethodPreference: PayPal.PaypalWalletExperienceContext.PaymentMethodPreference? = nil,
            orderUpdateCallbackConfig: PayPal.CallbackConfiguration? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.shippingPreference = shippingPreference
            self.contactPreference = contactPreference
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.appSwitchContext = appSwitchContext
            self.landingPage = landingPage
            self.userAction = userAction
            self.paymentMethodPreference = paymentMethodPreference
            self.orderUpdateCallbackConfig = orderUpdateCallbackConfig
        }
    }
}

extension PayPal.PaypalWalletExperienceContext.ShippingPreference {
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

extension PayPal.PaypalWalletExperienceContext.ContactPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_CONTACT_INFO": .noContactInfo
            case "UPDATE_CONTACT_INFO": .updateContactInfo
            case "RETAIN_CONTACT_INFO": .retainContactInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noContactInfo: "NO_CONTACT_INFO"
        case .updateContactInfo: "UPDATE_CONTACT_INFO"
        case .retainContactInfo: "RETAIN_CONTACT_INFO"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletExperienceContext.LandingPage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOGIN": .login
            case "GUEST_CHECKOUT": .guestCheckout
            case "NO_PREFERENCE": .noPreference
            case "BILLING": .billing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .login: "LOGIN"
        case .guestCheckout: "GUEST_CHECKOUT"
        case .noPreference: "NO_PREFERENCE"
        case .billing: "BILLING"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletExperienceContext.UserAction {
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

extension PayPal.PaypalWalletExperienceContext.PaymentMethodPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNRESTRICTED": .unrestricted
            case "IMMEDIATE_PAYMENT_REQUIRED": .immediatePaymentRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrestricted: "UNRESTRICTED"
        case .immediatePaymentRequired: "IMMEDIATE_PAYMENT_REQUIRED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletExperienceContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.PaypalWalletExperienceContext {
    public enum ContactPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noContactInfo
        case updateContactInfo
        case retainContactInfo
        case other(String)
    }
}

extension PayPal.PaypalWalletExperienceContext {
    public enum LandingPage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case guestCheckout
        case noPreference
        case billing
        case other(String)
    }
}

extension PayPal.PaypalWalletExperienceContext {
    public enum UserAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case payNow
        case other(String)
    }
}

extension PayPal.PaypalWalletExperienceContext {
    public enum PaymentMethodPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrestricted
        case immediatePaymentRequired
        case other(String)
    }
}
