public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowConfig: Hashable, Sendable, JSON.Coded {
        public var landingPageType: PayPal.FlowConfig.LandingPageType?
        public var bankTxnPendingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userAction: String?
        public var returnUriHttpMethod: PayPal.FlowConfig.ReturnUriHttpMethod?

        public init(
            landingPageType: PayPal.FlowConfig.LandingPageType? = nil,
            bankTxnPendingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userAction: String? = nil,
            returnUriHttpMethod: PayPal.FlowConfig.ReturnUriHttpMethod? = nil
        ) {
            self.landingPageType = landingPageType
            self.bankTxnPendingUrl = bankTxnPendingUrl
            self.userAction = userAction
            self.returnUriHttpMethod = returnUriHttpMethod
        }
    }
}

extension PayPal.FlowConfig.LandingPageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "login": .login
            case "billing": .billing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .login: "login"
        case .billing: "billing"
        case .other(let value): value
        }
    }
}

extension PayPal.FlowConfig.ReturnUriHttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension PayPal.FlowConfig {
    public enum LandingPageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case billing
        case other(String)
    }
}

extension PayPal.FlowConfig {
    public enum ReturnUriHttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
