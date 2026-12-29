public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationContext: Hashable, Sendable, JSON.Coded {
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var brandName: String?
        public var locale: String?
        public var shippingPreference: PayPal.ApplicationContext.ShippingPreference?
        public var userAction: PayPal.ApplicationContext.UserAction?
        public var paymentMethod: PayPal.ApplicationContext.PaymentMethod?

        public init(
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            brandName: String? = nil,
            locale: String? = nil,
            shippingPreference: PayPal.ApplicationContext.ShippingPreference? = nil,
            userAction: PayPal.ApplicationContext.UserAction? = nil,
            paymentMethod: PayPal.ApplicationContext.PaymentMethod? = nil
        ) {
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.brandName = brandName
            self.locale = locale
            self.shippingPreference = shippingPreference
            self.userAction = userAction
            self.paymentMethod = paymentMethod
        }
    }
}

extension PayPal.ApplicationContext.ShippingPreference {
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

extension PayPal.ApplicationContext.UserAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINUE": .`continue`
            case "SUBSCRIBE_NOW": .subscribeNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "CONTINUE"
        case .subscribeNow: "SUBSCRIBE_NOW"
        case .other(let value): value
        }
    }
}

extension PayPal.ApplicationContext.PaymentMethod.PayeePreferred {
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

extension PayPal.ApplicationContext.PaymentMethod {
    public enum PayeePreferred: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrestricted
        case immediatePaymentRequired
        case other(String)
    }
}

extension PayPal.ApplicationContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.ApplicationContext {
    public enum UserAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case subscribeNow
        case other(String)
    }
}

extension PayPal.ApplicationContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var payeePreferred: PayPal.ApplicationContext.PaymentMethod.PayeePreferred?

        public init(payeePreferred: PayPal.ApplicationContext.PaymentMethod.PayeePreferred? = nil) {
            self.payeePreferred = payeePreferred
        }
    }
}
