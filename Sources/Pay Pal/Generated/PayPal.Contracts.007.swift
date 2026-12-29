import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FindEligibleMethods: FindEligibleMethods.Interface, Sendable {
        public protocol Interface {
            func find(
                _ headers: PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.FindHeaders,
                _ request: PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.Find
            ) async throws(PayPal.Failure) -> PayPal.FindEligibleMethodsResponse
        }
    }
}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods: HTTP.Interface {}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods.Find: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments/find-eligible-methods"
        HTTP.Header.record(PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.FindHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.Find.self)
    }
}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods {
    public enum Request {}
}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods.Request {
    public struct FindHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?
        public var userAgent: String?
        public var payPalClientMetadataId: String?

        public init(payPalAuthAssertion: String? = nil, userAgent: String? = nil, payPalClientMetadataId: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
            self.userAgent = userAgent
            self.payPalClientMetadataId = payPalClientMetadataId
        }
    }
}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Find: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.FindEligibleMethodsRequestCustomer?
        public var purchaseUnits: [PayPal.EligibilityPurchaseUnitRequest]?
        public var preferences: PayPal.FindEligibleMethodsRequestPreferences?

        public init(
            customer: PayPal.FindEligibleMethodsRequestCustomer? = nil,
            purchaseUnits: [PayPal.EligibilityPurchaseUnitRequest]? = nil,
            preferences: PayPal.FindEligibleMethodsRequestPreferences? = nil
        ) {
            self.customer = customer
            self.purchaseUnits = purchaseUnits
            self.preferences = preferences
        }
    }
}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.FindHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion", "User-Agent", "PayPal-Client-Metadata-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion, userAgent: values.userAgent, payPalClientMetadataId: values.payPalClientMetadataId)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion, userAgent: userAgent, payPalClientMetadataId: payPalClientMetadataId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.FindEligibleMethods.Request.FindHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?
        @Named("User-Agent")
        public var userAgent: String?
        @Named("PayPal-Client-Metadata-Id")
        public var payPalClientMetadataId: String?

        public init(payPalAuthAssertion: String? = nil, userAgent: String? = nil, payPalClientMetadataId: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
            self.userAgent = userAgent
            self.payPalClientMetadataId = payPalClientMetadataId
        }
    }
}
