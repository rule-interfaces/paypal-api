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
    public struct Authorizations: Authorizations.Interface, Sendable {
        public protocol Interface {
            func get(authorizationId: String, _ headers: PayPalContracts.API.V2.Payments.Authorizations.Request.GetHeaders) async throws(PayPal.Failure) -> PayPal.AuthorizationDetails
            func capture(
                authorizationId: String,
                _ headers: PayPalContracts.API.V2.Payments.Authorizations.Request.CaptureHeaders,
                _ request: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.CaptureDetails>
            func reauthorize(
                authorizationId: String,
                _ headers: PayPalContracts.API.V2.Payments.Authorizations.Request.ReauthorizeHeaders,
                _ request: PayPalContracts.API.V2.Payments.Authorizations.Request.Reauthorize
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.AuthorizationDetails>
            func void(
                authorizationId: String,
                _ headers: PayPalContracts.API.V2.Payments.Authorizations.Request.VoidHeaders
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.AuthorizationDetails?>
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations: HTTP.Interface {}

extension PayPalContracts.API.V2.Payments.Authorizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payments/authorizations"
        \.authorizationId
        HTTP.Header.record(PayPalContracts.API.V2.Payments.Authorizations.Request.GetHeaders.self)
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments/authorizations"
        \.authorizationId
        "capture"
        HTTP.Header.record(PayPalContracts.API.V2.Payments.Authorizations.Request.CaptureHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.CaptureDetails.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.CaptureDetails.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Reauthorize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments/authorizations"
        \.authorizationId
        "reauthorize"
        HTTP.Header.record(PayPalContracts.API.V2.Payments.Authorizations.Request.ReauthorizeHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Payments.Authorizations.Request.Reauthorize.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.AuthorizationDetails.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.AuthorizationDetails.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments/authorizations"
        \.authorizationId
        "void"
        HTTP.Header.record(PayPalContracts.API.V2.Payments.Authorizations.Request.VoidHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<PayPal.AuthorizationDetails.Codec>>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(PayPal.AuthorizationDetails.coder))), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations {
    public enum Request {}
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension PayPalContracts.API.V2.Payments.Authorizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capture: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String?
        public var noteToPayer: String?
        public var amount: PayPal.Money?
        public var finalCapture: Bool?
        public var paymentInstruction: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction?
        public var softDescriptor: String?

        public init(
            invoiceId: String? = nil,
            noteToPayer: String? = nil,
            amount: PayPal.Money? = nil,
            finalCapture: Bool? = nil,
            paymentInstruction: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction? = nil,
            softDescriptor: String? = nil
        ) {
            self.invoiceId = invoiceId
            self.noteToPayer = noteToPayer
            self.amount = amount
            self.finalCapture = finalCapture
            self.paymentInstruction = paymentInstruction
            self.softDescriptor = softDescriptor
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request {
    public struct ReauthorizeHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension PayPalContracts.API.V2.Payments.Authorizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reauthorize: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money?

        public init(amount: PayPal.Money? = nil) {
            self.amount = amount
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request {
    public struct VoidHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?
        public var payPalRequestId: String?
        public var prefer: String?

        public init(payPalAuthAssertion: String? = nil, payPalRequestId: String? = nil, prefer: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.GetHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.CaptureHeaders {
    public static var names: [String] { ["PayPal-Request-Id", "Prefer", "PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId, prefer: values.prefer, payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.CaptureHeaders {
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

extension PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction.DisbursementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANT": .instant
            case "DELAYED": .delayed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "INSTANT"
        case .delayed: "DELAYED"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction {
    public enum DisbursementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case delayed
        case other(String)
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.Capture {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstruction: Hashable, Sendable, JSON.Coded {
        public var platformFees: [PayPal.PaymentsPlatformFee]?
        public var disbursementMode: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction.DisbursementMode?
        public var payeePricingTierId: String?
        public var payeeReceivableFxRateId: String?

        public init(
            platformFees: [PayPal.PaymentsPlatformFee]? = nil,
            disbursementMode: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction.DisbursementMode? = nil,
            payeePricingTierId: String? = nil,
            payeeReceivableFxRateId: String? = nil
        ) {
            self.platformFees = platformFees
            self.disbursementMode = disbursementMode
            self.payeePricingTierId = payeePricingTierId
            self.payeeReceivableFxRateId = payeeReceivableFxRateId
        }
    }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.ReauthorizeHeaders {
    public static var names: [String] { ["PayPal-Request-Id", "Prefer", "PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId, prefer: values.prefer, payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.ReauthorizeHeaders {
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

extension PayPalContracts.API.V2.Payments.Authorizations.Request.VoidHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion", "PayPal-Request-Id", "Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion, payPalRequestId: values.payPalRequestId, prefer: values.prefer)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion, payPalRequestId: payPalRequestId, prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Payments.Authorizations.Request.VoidHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?
        @Named("Prefer")
        public var prefer: String?

        public init(payPalAuthAssertion: String? = nil, payPalRequestId: String? = nil, prefer: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
        }
    }
}
