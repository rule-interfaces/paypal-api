public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallbackConfiguration: Hashable, Sendable, JSON.Coded {
        public var callbackEvents: [PayPal.CallbackConfiguration.CallbackEvents]
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(callbackEvents: [PayPal.CallbackConfiguration.CallbackEvents], callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.callbackEvents = callbackEvents
            self.callbackUrl = callbackUrl
        }
    }
}

extension PayPal.CallbackConfiguration.CallbackEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPING_ADDRESS": .shippingAddress
            case "SHIPPING_OPTIONS": .shippingOptions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shippingAddress: "SHIPPING_ADDRESS"
        case .shippingOptions: "SHIPPING_OPTIONS"
        case .other(let value): value
        }
    }
}

extension PayPal.CallbackConfiguration {
    public enum CallbackEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shippingAddress
        case shippingOptions
        case other(String)
    }
}
