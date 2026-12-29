import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Checkout.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trackers: Trackers.Interface, Sendable {
        public protocol Interface {
            func update(id: String, trackerId: String, _ headers: PayPalContracts.API.V2.Checkout.Orders.Trackers.Request.UpdateHeaders, _ request: [PayPal.Patch]) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Trackers: HTTP.Interface {}

extension PayPalContracts.API.V2.Checkout.Orders.Trackers.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/checkout/orders"
        \.id
        "trackers"
        \.trackerId
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Trackers.Request.UpdateHeaders.self)
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Trackers {
    public enum Request {}
}

extension PayPalContracts.API.V2.Checkout.Orders.Trackers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Trackers.Request.UpdateHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Trackers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}
