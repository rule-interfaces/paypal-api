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
import JSON
public import Pay_Pal_Types

extension PayPalContracts.API.V2.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func get(refundId: String, _ headers: PayPalContracts.API.V2.Payments.Refunds.Request.GetHeaders) async throws(PayPal.Failure) -> PayPal.PaymentsRefund
        }
    }
}

extension PayPalContracts.API.V2.Payments.Refunds: HTTP.Interface {}

extension PayPalContracts.API.V2.Payments.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payments/refunds"
        \.refundId
        HTTP.Header.record(PayPalContracts.API.V2.Payments.Refunds.Request.GetHeaders.self)
    }
}

extension PayPalContracts.API.V2.Payments.Refunds {
    public enum Request {}
}

extension PayPalContracts.API.V2.Payments.Refunds.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Payments.Refunds.Request.GetHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.Refunds.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}
