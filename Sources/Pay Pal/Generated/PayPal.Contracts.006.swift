import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captures: Captures.Interface, Sendable {
        public protocol Interface {
            func get(captureId: String) async throws(PayPal.Failure) -> PayPal.CaptureDetails
            func refund(
                captureId: String,
                _ headers: PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders,
                _ request: PayPalContracts.API.V2.Payments.Captures.Request.Refund
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.PaymentsRefund>
        }
    }
}

extension PayPalContracts.API.V2.Payments.Captures: HTTP.Interface {}

extension PayPalContracts.API.V2.Payments.Captures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payments/captures"
        \.captureId
    }
}

extension PayPalContracts.API.V2.Payments.Captures.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments/captures"
        \.captureId
        "refund"
        HTTP.Header.record(PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Payments.Captures.Request.Refund.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.PaymentsRefund.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.PaymentsRefund.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Payments.Captures {
    public enum Request {}
}

extension PayPalContracts.API.V2.Payments.Captures.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?
        public var prefer: String?
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, prefer: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Payments.Captures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money?
        public var customId: String?
        public var invoiceId: String?
        public var noteToPayer: String?
        public var paymentInstruction: PayPal.RefundPaymentInstruction?

        public init(amount: PayPal.Money? = nil, customId: String? = nil, invoiceId: String? = nil, noteToPayer: String? = nil, paymentInstruction: PayPal.RefundPaymentInstruction? = nil) {
            self.amount = amount
            self.customId = customId
            self.invoiceId = invoiceId
            self.noteToPayer = noteToPayer
            self.paymentInstruction = paymentInstruction
        }
    }
}

extension PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders {
    public static var names: [String] { ["PayPal-Request-Id", "Prefer", "PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId, prefer: values.prefer, payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?
        @Named("Prefer")
        public var prefer: String?
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, prefer: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}
